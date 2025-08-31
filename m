From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dprint
Date: Sun, 31 Aug 2025 02:33:52 +0000
Message-ID: <438758.c3239694184@nixpkgs.nixlore.dev>
In-Reply-To: <438758@nixpkgs.nixlore.dev>
References: <438758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438758#issuecomment-3239694184
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems https://github.com/NixOS/nixpkgs/pull/436967 correctly fixed the hydra build failures
```console
> hydra-check dprint
Build Status for nixpkgs.dprint.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.dprint.x86_64-linux
✔           dprint-0.50.1  2025-08-30  https://hydra.nixos.org/build/306338901
✖ (Failed)  dprint-0.50.1  2025-08-25  https://hydra.nixos.org/build/305570473
✔           dprint-0.50.1  2025-07-28  https://hydra.nixos.org/build/303349404
✔           dprint-0.50.1  2025-07-14  https://hydra.nixos.org/build/302377007
✔           dprint-0.50.1  2025-07-10  https://hydra.nixos.org/build/302270549
✔           dprint-0.50.0  2025-06-24  https://hydra.nixos.org/build/301118449
✔           dprint-0.50.0  2025-06-19  https://hydra.nixos.org/build/300570789
✔           dprint-0.50.0  2025-05-22  https://hydra.nixos.org/build/298167163
✔           dprint-0.49.1  2025-05-16  https://hydra.nixos.org/build/297133584
✔           dprint-0.49.1  2025-05-06  https://hydra.nixos.org/build/296138571
```
@GaetanLepage Is this issue a different problem?

>Unstable (25.11)
```console
> nix run nixpkgs/nixos-unstable#dprint -- --version
dprint 0.50.1
```
https://nixpkgs-tracker.ocfox.me/?pr=436967

https://github.com/user-attachments/assets/3e7a05d1-4ee1-4786-bd8d-1f913cdf3979
