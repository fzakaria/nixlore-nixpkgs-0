From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-20
Date: Tue, 25 Aug 2026 05:17:29 +0000
Message-ID: <554614.c5405748901@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614#issuecomment-5405748901
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.reno` fails
  A few dozen builds get blocked by this, no blockers probably.
  https://hydra.nixos.org/build/342923286/step/3/log/tail
  maintainers: @SuperSandro2000 @anthonyroussel @vinetos
  https://github.com/NixOS/nixpkgs/pull/554614#discussion_r3852555159
  6c17a0593637c5147bfd278c4ce083b1c715b576
- [x] `dotnet-hook` fails on various places
  About 20 jobs get blocked by this, no blockers probably.
  https://hydra.nixos.org/build/342979451/step/3/log/tail
  .NET team: @mdarocha @corngood @raphaelr @JamieMagee @anpin @meenzen https://github.com/NixOS/nixpkgs/pull/556420
