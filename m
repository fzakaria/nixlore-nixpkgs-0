From: "pho3nixf1re" <pho3nixf1re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python31{2,3}Packages.localstack-ext: build error due to missing dependencies
Date: Mon, 23 Mar 2026 17:40:26 +0000
Message-ID: <497663.c4112507779@nixpkgs.nixlore.dev>
In-Reply-To: <497663@nixpkgs.nixlore.dev>
References: <497663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497663#issuecomment-4112507779
X-GitHub-Login: pho3nixf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, restoring the removed dependencies has it working again. I would like to get this shipped for now so it unblocks things and makes localstack 4.12 stable in nix. For future record, it seems localstack is moving to a new CLI called `lstk`. See https://blog.localstack.cloud/localstack-for-aws-release-2026-03-0

Future use of localstack should use that instead.
