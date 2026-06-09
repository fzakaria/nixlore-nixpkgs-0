From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncyomi: migrate to pnpm 10 and fetcherVersion 4
Date: Tue, 09 Jun 2026 15:22:54 +0000
Message-ID: <529525.c4661285513@nixpkgs.nixlore.dev>
In-Reply-To: <529525@nixpkgs.nixlore.dev>
References: <529525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529525#issuecomment-4661285513
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Already been broken on darwin for quite a while....

Not according to hydra 

> hydra-check --channel master --arch aarch64-darwin syncyomi
> Build Status for syncyomi.aarch64-darwin on jobset nixpkgs/unstable
> https://hydra.nixos.org/job/nixpkgs/unstable/syncyomi.aarch64-darwin
> ✔              syncyomi-1.1.7  2026-06-06  https://hydra.nixos.org/build/331091831
> ✔              syncyomi-1.1.7  2026-06-04  https://hydra.nixos.org/build/330779606
> ⏹ (Cancelled)  syncyomi-1.1.7  2026-06-04  https://hydra.nixos.org/build/330757120
> ✔              syncyomi-1.1.7  2026-05-29  https://hydra.nixos.org/build/330627961
> ✔              syncyomi-1.1.7  2026-05-25  https://hydra.nixos.org/build/330334984
> ✔              syncyomi-1.1.7  2026-05-24  https://hydra.nixos.org/build/329755706
> ✔              syncyomi-1.1.7  2026-05-20  https://hydra.nixos.org/build/329489902
> ✔              syncyomi-1.1.7  2026-05-13  https://hydra.nixos.org/build/328901524
> ✔              syncyomi-1.1.7  2026-04-23  https://hydra.nixos.org/build/327187055
> ✔              syncyomi-1.1.7  2026-04-07  https://hydra.nixos.org/build/325879102
