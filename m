From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squashfsTools: fails to build
Date: Sun, 12 Apr 2026 18:52:35 +0000
Message-ID: <509294.c4232507498@nixpkgs.nixlore.dev>
In-Reply-To: <509294@nixpkgs.nixlore.dev>
References: <509294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509294#issuecomment-4232507498
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It looks like this issue was fixed on `master` via https://github.com/NixOS/nixpkgs/pull/502919
  - Hydra builds 4.7.5 just fine on unstable: https://hydra.nixos.org/job/nixpkgs/unstable/squashfsTools.aarch64-darwin
- You claim you're on stable, but stable only has version 4.7.4, not 4.7.5
  - Hydra builds 4.7.4 just fine on stable: https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/squashfsTools.aarch64-darwin
- `/nix/store/p3vqp1q712kpdc67638l21l7vw45ws4q-squashfs-4.7.5.drv` in your issue description matches https://hydra.nixos.org/build/324746149#tabs-details on Hydra, which is part of the unstable jobset

Have you tried bumping your nixpkgs revision?
