From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paseo: init at 0.8.0
Date: Mon, 07 Sep 2026 17:57:20 +0000
Message-ID: <560691.rc3951842663@nixpkgs.nixlore.dev>
In-Reply-To: <560691.patch.96d88391315d@nixpkgs.nixlore.dev>
References: <560691@nixpkgs.nixlore.dev> <560691.patch.96d88391315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560691#discussion_r3951842663
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paseo-relay/package.nix b/pkgs/by-name/pa/paseo-relay/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A distributed, protocol-compatible relay for Paseo";
> +    homepage = "https://github.com/getpaseo/paseo-relay";
> +    license = lib.licenses.tost;

I think this needs to be asl2
