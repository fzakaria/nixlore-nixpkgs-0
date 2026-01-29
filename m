From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Thu, 29 Jan 2026 10:45:16 +0000
Message-ID: <484546.rc2741030983@nixpkgs.nixlore.dev>
In-Reply-To: <484546.rc2734042887@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev> <484546.rc2734042887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#discussion_r2741030983
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "OpenStack SDK and client extensions for Open Telekom Cloud services";
> +    homepage = "https://github.com/opentelekomcloud/python-otcextensions";
> +    changelog = "https://github.com/opentelekomcloud/python-otcextensions/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    teams = [ lib.teams.openstack ];

Hey !

I'm happy to help maintain this component, even though it's not a core OpenStack project.

I’m not an user myself, but since it's tightly tied to the OpenStack ecosystem, I’m onboard!

If there are more requests for projects like this one, we might create a special team one day :smile:
