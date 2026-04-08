From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Wed, 08 Apr 2026 13:25:57 +0000
Message-ID: <506952.rc3051626594@nixpkgs.nixlore.dev>
In-Reply-To: <506952.rc3037156856@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev> <506952.rc3037156856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#discussion_r3051626594
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -99,6 +99,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    patches = [ ];
>  
> +  postPatch = ''

There were examples of exploits that were intentionally put in binary distributions on github when source code didn't have them. It reduces the surface of potential attacks, since those assets contain executable code.
