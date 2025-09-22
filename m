From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncthing: add api key option and fix `override{Folder,Device}s` handling
Date: Mon, 22 Sep 2025 13:38:06 +0000
Message-ID: <441818.rc2368451143@nixpkgs.nixlore.dev>
In-Reply-To: <441818.patch.d01570d088cd@nixpkgs.nixlore.dev>
References: <441818@nixpkgs.nixlore.dev> <441818.patch.d01570d088cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441818#discussion_r2368451143
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -285,6 +285,8 @@
>  
>  - `services.pds` has been renamed to `services.bluesky-pds`.
>  
> +- `services.syncthing` now includes an `apiKeyFile` option and the behavior of `overrideFolders`/`overrideDevices` has been fixed so that pre-existing folders or devices aren't re-created on startup anymore meaning any change to a folder or device done manually through the GUI or API does not get reset.

Isn't the point for the Syncthing service to be as declarative as possible so that it matches your configuration?
