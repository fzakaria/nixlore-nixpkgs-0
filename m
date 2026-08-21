From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:15:02 +0000
Message-ID: <550073.rc3830940000@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3830940000
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,963 @@
> [...]
> +      meta = {
> +        description = "An open-source framework for building federated digital spaces where people can gather, interact, and form communities online";
> +        homepage = "https://bonfirenetworks.org";
> +        license = with lib.licenses; [
> +          agpl3Only
> +          cc0
> +        ];
> +        teams = [ lib.teams.ngi ];

If you're not officially part of the team, should there not also be a `maintainers` line with you linked?
