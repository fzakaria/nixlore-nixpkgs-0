From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-11-16
Date: Sun, 22 Nov 2026 04:30:51 +0000
Message-ID: <588926.c7074219403@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926#issuecomment-7074219403
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.fiona` regressed some tests
  https://hydra.nixos.org/build/354349676/step/1/log/tail
  Maintainers: @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen
  (not a merge blocker, I'd say, but report says ~250 jobs get blocked by that)
  PR #592000
