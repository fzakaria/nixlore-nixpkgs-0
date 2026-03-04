From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] org-freedesktop-filemanager1-common: init at 0-unstable-2025-10-12
Date: Wed, 04 Mar 2026 01:28:12 +0000
Message-ID: <492161.rc2881323441@nixpkgs.nixlore.dev>
In-Reply-To: <492161.patch.e7463d808a3a@nixpkgs.nixlore.dev>
References: <492161@nixpkgs.nixlore.dev> <492161.patch.e7463d808a3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492161#discussion_r2881323441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix b/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Using File Manager DBus Interface to open file manager and hover over file(s)/folder(s)";
> +    homepage = "https://github.com/boydaihungst/org.freedesktop.FileManager1.common";
> +    downloadPage = "https://github.com/boydaihungst/org.freedesktop.FileManager1.common";

```suggestion
```
We do not set this, if it is identically
