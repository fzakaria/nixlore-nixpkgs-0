From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-sync: Add package brave-sync to nixpkgs.
Date: Thu, 02 Oct 2025 18:19:01 +0000
Message-ID: <448018.rc2399686190@nixpkgs.nixlore.dev>
In-Reply-To: <448018.r3295764575@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev> <448018.r3295764575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018#discussion_r2399686190
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-sync/package.nix b/pkgs/by-name/go/go-sync/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/brave/go-sync/server.version=${version}"
> +    "-X github.com/brave/go-sync/server.buildTime=${buildTimestamp}"
> +    "-X github.com/brave/go-sync/server.commit=${commitId}"

```suggestion
    "-X github.com/brave/go-sync/server.commit=${src.rev}"
```
