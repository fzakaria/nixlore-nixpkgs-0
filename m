From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edgetx: 2.11.5 -> 2.12.5
Date: Sat, 14 Nov 2026 19:37:29 +0000
Message-ID: <572827.rc4575354509@nixpkgs.nixlore.dev>
In-Reply-To: <572827.patch.f64c7b768f51@nixpkgs.nixlore.dev>
References: <572827@nixpkgs.nixlore.dev> <572827.patch.f64c7b768f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572827#discussion_r4575354509
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
> @@ -166,6 +167,11 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postBuild
>    '';
>  
> +  postInstall = ''
> +    # What in god's name is upstreaming doing?

I'm supportive of the comment, but maybe we move it out of the shell script and into the Nix expression?
