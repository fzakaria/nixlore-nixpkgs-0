From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] various: fix `meta.changelog` in orphaned packages, batch 3
Date: Fri, 15 May 2026 22:03:11 +0000
Message-ID: <516195.rc3251232910@nixpkgs.nixlore.dev>
In-Reply-To: <516195.patch.d310323eed56@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev> <516195.patch.d310323eed56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195#discussion_r3251232910
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pg8000/default.nix b/pkgs/development/python-modules/pg8000/default.nix
> @@ -37,8 +37,8 @@ buildPythonPackage rec {
>  
>    meta = {
>      description = "Python driver for PostgreSQL";
> -    homepage = "https://github.com/tlocke/pg8000";
> -    changelog = "https://github.com/tlocke/pg8000#release-notes";
> +    homepage = "https://codeberg.org/tlocke/pg8000";
> +    changelog = "https://codeberg.org/tlocke/pg8000#release-notes";

Can you use the tag in this url (like GitHub)?
