From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8548 -> 8667
Date: Sun, 05 Apr 2026 12:27:48 +0000
Message-ID: <506117.rc3036804590@nixpkgs.nixlore.dev>
In-Reply-To: <506117.patch.31b2fc17c92e@nixpkgs.nixlore.dev>
References: <506117@nixpkgs.nixlore.dev> <506117.patch.31b2fc17c92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506117#discussion_r3036804590
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -99,6 +99,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    patches = [ ];
>  
> +  postPatch = ''
> +    find tools/server/public -type f -not -name loading.html -delete # remove pre-compiled assets

```suggestion
    # remove pre-compiled assets
    find tools/server/public -type f -not -name loading.html -delete
```
