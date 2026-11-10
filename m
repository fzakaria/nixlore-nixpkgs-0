From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Tue, 10 Nov 2026 11:06:01 +0000
Message-ID: <582741.rc4524107091@nixpkgs.nixlore.dev>
In-Reply-To: <582741.rc4501582518@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.rc4501582518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4524107091
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -67,10 +66,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "Fully functional local Cloud stack";
> +    description = "Fully functional local Cloud stack (legacy CLI)";
>      homepage = "https://github.com/localstack/localstack";
>      license = lib.licenses.asl20;

I don't think I can get this open sourced in the short term, so the most practical route is to now mark it unfree, which I've done in my latest push.
