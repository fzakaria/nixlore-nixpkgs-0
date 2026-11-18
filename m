From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compas: init at 2.15.1
Date: Wed, 18 Nov 2026 10:40:58 +0000
Message-ID: <519459.rc4612559664@nixpkgs.nixlore.dev>
In-Reply-To: <519459.rc4567248891@nixpkgs.nixlore.dev>
References: <519459@nixpkgs.nixlore.dev> <519459.rc4567248891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519459#discussion_r4612559664
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compas/default.nix b/pkgs/development/python-modules/compas/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "test_open_file_url_image"
> +    "test_open_file_url_text"
> +    "test_xml_from_url"
> +  ]
> +  ++ lib.optionals stdenv.buildPlatform.isDarwin [
> +    "test_basic_rpc_call"
> +    "test_switch_package"
> +  ];

Connecting to nixpkgs-review-gha run through upterm, entering nix develop, and running all phases including pytestCheckPhase works even though nixpkgs-review fails. I think we should ignore the failure since CI here is green.
