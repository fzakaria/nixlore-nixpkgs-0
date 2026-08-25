From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 25 Aug 2026 13:09:13 +0000
Message-ID: <550046.rc3853267882@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.1f735e93754e@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.1f735e93754e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3853267882
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/greenlight.nix b/nixos/tests/greenlight.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ...
> +}:
> +
> +{
> +  name = "greenlight";
> +  meta = {
> +    maintainers = [ lib.maintainers.onny ];
> +    teams = [ lib.teams.greenlight ];

is there a greenlight team (or BBB team)? shouldn't this be ngi team instead?
