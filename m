From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Tue, 09 Sep 2025 04:30:23 +0000
Message-ID: <435914.rc2331979048@nixpkgs.nixlore.dev>
In-Reply-To: <435914.patch.a7b73a106a1a@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev> <435914.patch.a7b73a106a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#discussion_r2331979048
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/nghttp3/package.nix b/pkgs/by-name/ng/nghttp3/package.nix
> @@ -32,13 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> -  passthru.tests = {
> -    inherit curlHTTP3;
> -  };

Shouldn’t this have `curl` instead? (Though it’s kind of hard to avoid building `curl`, I guess.)
