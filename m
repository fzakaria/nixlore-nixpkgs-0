From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.mcp: use mcp_1 on incompatible dependents
Date: Thu, 05 Nov 2026 17:48:14 +0000
Message-ID: <583437.c6665100277@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437#issuecomment-6665100277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about one per dependency? So it's easier to revert the dependent tree when fastmcp or posthog is updated

No, one per package and please follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions.
