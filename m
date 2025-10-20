From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Mon, 20 Oct 2025 19:36:03 +0000
Message-ID: <453923.rc2445926465@nixpkgs.nixlore.dev>
In-Reply-To: <453923.rc2445726628@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.rc2445726628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2445926465
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1412,21 +1406,38 @@ rec {
>  
>    # Wrapper around `streamNixShellImage` to build an image from the result.
>    #
> +  # Deprecated. Use `streamNixShellImage` + `writeImageStream` instead.

Hm maybe we should update this and the manual to say something like:

```md
To support image stream overrides, use `stream*Image` + `writeImageStream` instead.
```
