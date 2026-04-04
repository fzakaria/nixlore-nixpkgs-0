From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8548 -> 8667
Date: Sat, 04 Apr 2026 11:17:05 +0000
Message-ID: <506117.rc3035472791@nixpkgs.nixlore.dev>
In-Reply-To: <506117.rc3030480906@nixpkgs.nixlore.dev>
References: <506117@nixpkgs.nixlore.dev> <506117.rc3030480906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506117#discussion_r3035472791
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -100,7 +100,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    patches = [ ];
>  
>    postPatch = ''
> -    rm tools/server/public/index.html.gz
> +    find tools/server/public -type f -not -name loading.html -delete

https://github.com/user-attachments/assets/52b3e96c-484a-4059-adf3-66668b9a3ada
