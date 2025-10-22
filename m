From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Wed, 22 Oct 2025 11:17:29 +0000
Message-ID: <453209.c3431871552@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#issuecomment-3431871552
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ahk_x11` failure seems not related to this PR. It failed in last ran of hydra.

```console
> hydra-check ahk_x11
Build Status for nixpkgs.ahk_x11.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ahk_x11.x86_64-linux
✖ (Failed)     ahk_x11-1.0.6                      2025-10-21  https://hydra.nixos.org/build/310362870
✔              ahk_x11-1.0.6                      2025-10-05  https://hydra.nixos.org/build/308802428
✔              ahk_x11-1.0.6                      2025-09-17  https://hydra.nixos.org/build/307642986
✔              ahk_x11-1.0.5-unstable-2025-09-04  2025-09-11  https://hydra.nixos.org/build/306880442
✔              ahk_x11-1.0.5-unstable-2025-09-04  2025-09-08  https://hydra.nixos.org/build/306853546
✔              ahk_x11-1.0.4-unstable-2025-01-30  2025-08-25  https://hydra.nixos.org/build/305559811
✔              ahk_x11-1.0.4-unstable-2025-01-30  2025-07-27  https://hydra.nixos.org/build/303338672
✔              ahk_x11-1.0.4-unstable-2025-01-30  2025-07-13  https://hydra.nixos.org/build/302366243
⏹ (Cancelled)  ahk_x11-1.0.4-unstable-2025-01-30  2025-07-13  https://hydra.nixos.org/build/302270034
✔              ahk_x11-1.0.4-unstable-2025-01-30  2025-06-18  https://hydra.nixos.org/build/300560069
```
