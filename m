From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-08
Date: Fri, 16 Oct 2026 07:07:04 +0000
Message-ID: <571813.c6210078849@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813#issuecomment-6210078849
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressions which I do _not_ consider blocking:
 - [ ] `aw-qt` [fails to build](https://hydra.nixos.org/build/349276921)
   > peewee==3.* not satisfied by version 4.4.0
   
   Maintainers: @huantianad

 - [x] `python3Packages.beets` in makeWrapper trouble
   https://hydra.nixos.org/build/349271185/step/3/log/tail
   Maintainers: @montchr @doronbehar @lovesegfault @pjones @staticdev
   https://github.com/NixOS/nixpkgs/pull/574819
   
 - [ ] `python313Packages.pygame-original` fails to build
   https://hydra.nixos.org/build/349110605/step/2/log/tail
   Maintainers: @emilytrau
   
 - [ ] `godotPackages.godot*` fails to find harfbuzz-vector
   https://hydra.nixos.org/build/348679493/step/6/log/tail
   https://hydra.nixos.org/build/348679531/step/5/log/tail
   Maintainers: @corngood @shiryel
