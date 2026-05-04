From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libplacebo: 7.351.0 -> 7.360.1
Date: Mon, 04 May 2026 13:09:34 +0000
Message-ID: <501547.rc3181750823@nixpkgs.nixlore.dev>
In-Reply-To: <501547.patch.e82d91782b7c@nixpkgs.nixlore.dev>
References: <501547@nixpkgs.nixlore.dev> <501547.patch.e82d91782b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501547#discussion_r3181750823
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
> @@ -22,24 +21,16 @@
> [...]
> -  version = "7.351.0";
> +  version = "7.360.1";
>  
>    src = fetchFromGitLab {
>      domain = "code.videolan.org";
>      owner = "videolan";
>      repo = "libplacebo";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
