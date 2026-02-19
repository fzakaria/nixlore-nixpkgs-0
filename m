From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Thu, 19 Feb 2026 20:11:36 +0000
Message-ID: <486412.c3929685402@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3929685402
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ### `aarch64-darwin`
> > ❌ 1 package failed to build:
> 
> to solve this do i have to do something like the following?
> 
> ```nix
> platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux"];
> ```

The problem is that `pnpmFetchDeps` is returning a different hash on Darwin vs linux. Let me go ask some other Darwin maintainers. You don't need to change anything at this time.
