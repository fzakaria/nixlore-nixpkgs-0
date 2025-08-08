From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: add runtime dependency: `gitMinimal`
Date: Fri, 08 Aug 2025 06:40:54 +0000
Message-ID: <431805.c3166746821@nixpkgs.nixlore.dev>
In-Reply-To: <431805@nixpkgs.nixlore.dev>
References: <431805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431805#issuecomment-3166746821
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nh or nix

try running `PATH= /run/current-system/sw/bin/nix flake update` on a flake with git inputs. but, judging by the error message, it's Nix that reports it, not Nh
