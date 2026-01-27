From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Tue, 27 Jan 2026 22:17:02 +0000
Message-ID: <484546.rc2734042887@nixpkgs.nixlore.dev>
In-Reply-To: <484546.patch.d1a95689355e@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev> <484546.patch.d1a95689355e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#discussion_r2734042887
X-GitHub-Login: anthonyroussel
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

Question for reviewers: are you okay with assigning OpenStack team as the maintainer of this package?

The OpenStack Open Telekom Cloud extensions are fully open source, but they are maintained by a private company (Open Telekom Cloud), and the code is not part of the OpenStack core components. So I just wanted to check with you whether this package falls within the scope of the OpenStack nixpkgs team.

@SuperSandro2000 @Vinetos
