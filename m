From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-07
Date: Mon, 10 Aug 2026 12:25:41 +0000
Message-ID: <550199.c5240172558@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199#issuecomment-5240172558
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `python3Packages.mediapy` fails now (ffmpeg_9 ?)
  blocks a few dozen jobs only, perhaps
  https://hydra.nixos.org/build/341435907/step/2/log/tail
  maintainer: @mcwitt
- [x] `rocmPackages.rocprofiler-sdk` fails now (fmt update?)
  blocks ~600 jobs
  https://hydra.nixos.org/build/341443164/step/2/log/tail
  no .meta.maintainers
  https://github.com/NixOS/nixpkgs/pull/551149
- [x] `python3Packages.oslo-log` fails now
  blockes a few dozen jobs only, perhaps
  https://hydra.nixos.org/build/341436831/step/3/log/tail
  maintainers: @SuperSandro2000 @anthonyroussel @vinetos
