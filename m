From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: drop
Date: Tue, 02 Sep 2025 13:26:44 +0000
Message-ID: <435059.rc2316095791@nixpkgs.nixlore.dev>
In-Reply-To: <435059.patch.6465365d48a0@nixpkgs.nixlore.dev>
References: <435059@nixpkgs.nixlore.dev> <435059.patch.6465365d48a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435059#discussion_r2316095791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2103,6 +2103,8 @@ mapAliases {
>    scitoken-cpp = scitokens-cpp; # Added 2024-02-12
>    scry = throw "'scry' has been removed as it was archived upstream. Use 'crystalline' instead"; # Added 2025-02-12
>    scudcloud = throw "'scudcloud' has been removed as it was archived by upstream"; # Added 2025-07-24
> +  seafile-server = throw "'seafile-server' has been removed as it is unmaintained and no longer supported upstream"; # Added 2025-08-21
> +  seahub = throw "'seahub' has been removed as it is unmaintained and no longer supported upstream"; # Added 2025-08-21

Sorry, but that's just wrong. The project is still supported upstream. This sounds like it is abandoned or something, which it clearly is not.

The current version in Nixpkgs is from July 2024, so we can say it is unmaintained *in Nixpkgs*. But the latest version upstream is pretty new.

Since you were the maintainer before and are deciding not to maintain it anymore, we can just say "this is unmaintained, period".

(same thing about the docker reference in the release notes - please remove that)
