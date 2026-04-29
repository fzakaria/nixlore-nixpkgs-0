From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Wed, 29 Apr 2026 02:35:49 +0000
Message-ID: <503456.rc3158294534@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3143192637@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3143192637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3158294534
X-GitHub-Login: KitsuneDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  vulkan-headers,
> +  vulkan-loader,
> +  python3Packages,
> +}:
> +let
> +  version = "0.1.3";
> +in
> +stdenv.mkDerivation {

@drupol This is exactly what I wanted from the beginning! It makes way more sense. I will edit it to use `finalAttrs` - thank you for pointing me towards it <3
