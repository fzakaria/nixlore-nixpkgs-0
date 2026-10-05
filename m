From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Mon, 05 Oct 2026 12:32:05 +0000
Message-ID: <568656.rc4183997959@nixpkgs.nixlore.dev>
In-Reply-To: <568656.rc4173851756@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.rc4173851756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4183997959
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Serverless peer-to-peer terminal sharing with tmate-like semantics";
> +    homepage = "https://comrade.makrotopia.org/";
> +    license = lib.licenses.agpl3Plus;
> +    platforms = lib.platforms.unix;

I'm not going to maintain support for non-unix systems, so unless there is another maintainer that wants to sign on to do that, then it is true for now.
