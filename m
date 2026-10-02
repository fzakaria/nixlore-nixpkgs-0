From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Fri, 02 Oct 2026 09:22:48 +0000
Message-ID: <568656.rc4164433810@nixpkgs.nixlore.dev>
In-Reply-To: <568656.rc4160760702@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.rc4160760702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4164433810
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Serverless peer-to-peer terminal sharing with tmate-like semantics";
> +    homepage = "https://comrade.makrotopia.org/";
> +    license = lib.licenses.agpl3Plus;
> +    # the libdht derivation is currently not building on darwin
> +    platforms = lib.platforms.linux;

Ah. I was wondering about that. Okay, makes sense; reverted.
