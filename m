From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] backrest.services.default: init
Date: Sun, 12 Jul 2026 17:01:10 +0000
Message-ID: <541020.rc3566726983@nixpkgs.nixlore.dev>
In-Reply-To: <541020.patch.7139f9d95006@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev> <541020.patch.7139f9d95006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020#discussion_r3566726983
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/backrest/config.json b/nixos/tests/backrest/config.json
> @@ -0,0 +1,22 @@
> +{
> +    "version": 6,

This could be fragile, maybe an update script can auto generate this.
