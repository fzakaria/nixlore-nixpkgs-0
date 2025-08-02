From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtgreet: 2.0.3.95 -> 2.0.4
Date: Sat, 02 Aug 2025 13:30:06 +0000
Message-ID: <428664.rc2249250947@nixpkgs.nixlore.dev>
In-Reply-To: <428664.rc2233877663@nixpkgs.nixlore.dev>
References: <428664@nixpkgs.nixlore.dev> <428664.rc2233877663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428664#discussion_r2249250947
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
> @@ -17,7 +17,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "qtgreet";
> -  version = "2.0.3.95";
> +  version = "2.0.4";

For some reason the hash is the same, it builds just fine (as seen in my nixpkgs-review comment).
