From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grummage: init at 2.0.0
Date: Tue, 16 Dec 2025 08:53:17 +0000
Message-ID: <470556.rc2622366284@nixpkgs.nixlore.dev>
In-Reply-To: <470556.patch.0d23ad854ffb@nixpkgs.nixlore.dev>
References: <470556@nixpkgs.nixlore.dev> <470556.patch.0d23ad854ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470556#discussion_r2622366284
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grummage/package.nix b/pkgs/by-name/gr/grummage/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ grype ]}" ];
> +
> +  # no included tests or version flag
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Interactive terminal frontend to Grype";
> +    homepage = "https://github.com/popey/grummage";

```suggestion
    homepage = "https://github.com/popey/grummage";
    changelog = "https://github.com/popey/grummage/releases/tag/${src.tag}";
```
