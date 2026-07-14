From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak.plugins: drop scim-for-keycloak and scim-keycloak-user-storage-spi
Date: Tue, 14 Jul 2026 11:21:27 +0000
Message-ID: <541716.rc3578497625@nixpkgs.nixlore.dev>
In-Reply-To: <541716.patch.05b2a58d0e29@nixpkgs.nixlore.dev>
References: <541716@nixpkgs.nixlore.dev> <541716.patch.05b2a58d0e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541716#discussion_r3578497625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix

Please add an alias for them that is gated behind config.allowAliases
