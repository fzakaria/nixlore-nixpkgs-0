From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: fix license
Date: Tue, 01 Dec 2026 08:18:51 +0000
Message-ID: <595190.rc4751112151@nixpkgs.nixlore.dev>
In-Reply-To: <595190.rc4733225331@nixpkgs.nixlore.dev>
References: <595190@nixpkgs.nixlore.dev> <595190.rc4733225331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595190#discussion_r4751112151
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.i-scream.org/libstatgrab/";
>      description = "Library that provides cross platforms access to statistics about the running system";
>      maintainers = [ ];
> -    license = lib.licenses.gpl2;
> +    license = [

There is no need to wait. I just wanted to clarify the difference between this case and what's mentioned in the docs. Turns out you're an expert on licensing. Thanks for your help! And for the new PR that clarifies this case in the docs.
