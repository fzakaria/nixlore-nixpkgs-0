From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sat, 08 Nov 2025 07:39:18 +0000
Message-ID: <457402.rc2506353307@nixpkgs.nixlore.dev>
In-Reply-To: <457402.patch.e2d8a70246fb@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.patch.e2d8a70246fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2506353307
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copyparty-full-buggy/package.nix b/pkgs/by-name/co/copyparty-full-buggy/package.nix
> @@ -0,0 +1,17 @@
> [...]
> +  withZeroMQ = true;
> +  withFTP = true;
> +  withFTPS = true;
> +  withTFTP = true;
> +  withMagic = true;
> +  withSMB = true;
> +  nameSuffix = "-most";
> +  longDescription = "Almost-full variant, all dependencies and features except those marked buggy";

```suggestion
  longDescription = "Almost-full variant, all dependencies and features including those marked buggy";
```
right?
