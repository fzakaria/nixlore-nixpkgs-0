From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cringify: drop
Date: Tue, 16 Dec 2025 02:45:35 +0000
Message-ID: <471143.rc2621554556@nixpkgs.nixlore.dev>
In-Reply-To: <471143.patch.a61ec7d5ced4@nixpkgs.nixlore.dev>
References: <471143@nixpkgs.nixlore.dev> <471143.patch.a61ec7d5ced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471143#discussion_r2621554556
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -465,6 +465,7 @@ mapAliases {
>    cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
>    cpr = warnAlias "'cpr' has been renamed to/replaced by 'libcpr'" libcpr; # Added 2025-11-17
>    create-cycle-app = throw "'create-cycle-app' has been removed because it is unmaintained and has issues installing with recent nodejs versions."; # Added 2025-11-01
> +  cringify = throw "'cringify' has been removed as it is unmaintained";

```suggestion
  cringify = throw "'cringify' has been removed as it is unmaintained"; # Added 2025-12-16
```
