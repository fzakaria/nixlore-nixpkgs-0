From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse2: drop
Date: Tue, 19 May 2026 11:55:36 +0000
Message-ID: <521536.c4487466821@nixpkgs.nixlore.dev>
In-Reply-To: <521536@nixpkgs.nixlore.dev>
References: <521536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521536#issuecomment-4487466821
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've removed the following from `all-packages.nix`, since it feels very hacky... Are there reasons to keep it?
> 
> ```nix
>   fuse3 = lowPrio (
>     if stdenv.hostPlatform.isDarwin then macfuse-stubs.override { isFuse3 = true; } else fuse
>   );
> ```

To not effectively drop FUSE support on macOS?
