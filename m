From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.licenses: do some cleanup
Date: Sun, 31 Aug 2025 10:38:33 +0000
Message-ID: <438617.rc2312397399@nixpkgs.nixlore.dev>
In-Reply-To: <438617.patch.7efb7bee708c@nixpkgs.nixlore.dev>
References: <438617@nixpkgs.nixlore.dev> <438617.patch.7efb7bee708c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438617#discussion_r2312397399
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -650,11 +650,6 @@ lib.mapAttrs mkLicense (
>        fullName = "GNU General Public License v2.0 only";
>      };
>  
> -    gpl2UBDLPlus = {
> -      fullName = "GNU General Public License v3.0 or later (with UBDL exception)";

I assume this saying "v3.0" was a typo?
