From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.astro-build.astro-vscode
Date: Thu, 19 Nov 2026 21:42:25 +0000
Message-ID: <588735.c7023018508@nixpkgs.nixlore.dev>
In-Reply-To: <588735@nixpkgs.nixlore.dev>
References: <588735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588735#issuecomment-7023018508
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this was already fixed in https://github.com/NixOS/nixpkgs/pull/588736. It'll land in unstable in the next few days. You can also opt to use #590583, which is my PR that uses the latest universal extension variant, which doesn't need a platform-specific source.
