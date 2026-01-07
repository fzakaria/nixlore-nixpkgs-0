From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailsnitch: init at 1.4.0
Date: Wed, 07 Jan 2026 09:54:27 +0000
Message-ID: <477405.rc2667766288@nixpkgs.nixlore.dev>
In-Reply-To: <477405.patch.c52675475c1b@nixpkgs.nixlore.dev>
References: <477405@nixpkgs.nixlore.dev> <477405.patch.c52675475c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477405#discussion_r2667766288
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailsnitch/package.nix b/pkgs/by-name/ta/tailsnitch/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  vendorHash = "sha256-khw9K4sKhubhkccoC4f923Aw2Cj9eKpVqLHZICdkTXw=";
> +
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/Adversis/tailsnitch/cmd.Version=${finalAttrs.version}"
> +    "-X github.com/Adversis/tailsnitch/cmd.BuildID=${finalAttrs.version}"

```suggestion
    "-X=github.com/Adversis/tailsnitch/cmd.BuildID=${finalAttrs.version}"
```
