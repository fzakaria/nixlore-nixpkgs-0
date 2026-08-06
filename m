From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.3.2 -> 4.4.0, biblesync 2.1.0 -> 2.2.0
Date: Thu, 06 Aug 2026 17:43:23 +0000
Message-ID: <548658.rc3730887238@nixpkgs.nixlore.dev>
In-Reply-To: <548658.rc3730857601@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev> <548658.rc3730857601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658#discussion_r3730887238
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biblesync/package.nix b/pkgs/by-name/bi/biblesync/package.nix
> @@ -49,6 +40,5 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.publicDomain;
>      maintainers = [ ];
> -    platforms = lib.platforms.linux;

Does it need to be specified? I thought it was just an optional field used to filter availability when present. If it needs to be listed then yes, I'll set it to `lib.platforms.all`.
