From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: remove rotten default value comment for `fsType`
Date: Sun, 26 Apr 2026 14:06:57 +0000
Message-ID: <513481.rc3143596497@nixpkgs.nixlore.dev>
In-Reply-To: <513481.patch.505af79a4cea@nixpkgs.nixlore.dev>
References: <513481@nixpkgs.nixlore.dev> <513481.patch.505af79a4cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513481#discussion_r3143596497
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -357,8 +357,7 @@ in
>          entry in the list is an attribute set with the following fields:
>          `mountPoint`, `device`,
>          `fsType` (a file system type recognised by
> -        {command}`mount`; defaults to
> -        `"auto"`), and `options`
> +        {command}`mount`, and `options`
>          (the mount options passed to {command}`mount` using the

You dropped the closing parentheses
