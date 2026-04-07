From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Tue, 07 Apr 2026 07:28:44 +0000
Message-ID: <481765.c4197261299@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4197261299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`groff` now fails to build on aarch64-darwin, apparently:
https://hydra.nixos.org/build/325914689/nixlog/1/tail
(I'm not 100% sure this PR is the culprit, but it seems likely and it's relevant either way.)
