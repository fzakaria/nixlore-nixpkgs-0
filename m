From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.mcp: use mcp_1 on incompatible dependents
Date: Thu, 05 Nov 2026 17:04:06 +0000
Message-ID: <583437.c6664126386@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437#issuecomment-6664126386
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One commit per package.

How about one per dependency? So it's easier to revert the dependent tree when fastmcp or posthog is updated
