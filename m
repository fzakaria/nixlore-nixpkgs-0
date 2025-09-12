From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.86.4 -> 1.86.5
Date: Fri, 12 Sep 2025 00:39:05 +0000
Message-ID: <437536.c3283094945@nixpkgs.nixlore.dev>
In-Reply-To: <437536@nixpkgs.nixlore.dev>
References: <437536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437536#issuecomment-3283094945
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.88.1 is out: https://github.com/tailscale/tailscale/releases/tag/v1.88.1

Yes, and because it relies on Go 1.25.1 specifically (rejects being built with 1.25.0) it will need to go through staging due to https://github.com/NixOS/nixpkgs/pull/441125. At least as I see it.

I opened https://github.com/NixOS/nixpkgs/pull/442245
