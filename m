From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-01-12
Date: Wed, 14 Jan 2026 09:10:35 +0000
Message-ID: <479279.c3748540934@nixpkgs.nixlore.dev>
In-Reply-To: <479279@nixpkgs.nixlore.dev>
References: <479279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479279#issuecomment-3748540934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.setproctitle` fails tests on *-darwin
  https://hydra.nixos.org/build/319092152/nixlog/1/tail
  Same issue on `release-25.11`, too, causing lots of transitive failures.
  maintainer: @exi
  https://github.com/NixOS/nixpkgs/pull/481408
