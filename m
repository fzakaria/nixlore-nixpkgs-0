From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 1.7.0 -> 1.8.1
Date: Sat, 26 Jul 2025 08:23:01 +0000
Message-ID: <425603.c3121491101@nixpkgs.nixlore.dev>
In-Reply-To: <425603@nixpkgs.nixlore.dev>
References: <425603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425603#issuecomment-3121491101
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can see this happens because you only apply the `modPostBuild` on Darwin and not on all platforms, causing the hash to be different on Darwin in comparison to other platforms.
> 
> https://github.com/NixOS/nixpkgs/blob/df4f252ca58590fa01dd6e772c2235d8d52dfa4d/doc/languages-frameworks/go.section.md?plain=1#L108-L111

Yes, I saw that. I wonder why my previous build worked—probably because Nix used a cached version of go-modules. Force-pushed the fix.
