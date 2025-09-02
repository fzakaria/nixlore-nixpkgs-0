From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.30.0 -> 2.0.3; nixos/synthing: fix flags against 2.0
Date: Tue, 02 Sep 2025 12:28:47 +0000
Message-ID: <436432.rc2315935397@nixpkgs.nixlore.dev>
In-Reply-To: <436432.patch.063267b71192@nixpkgs.nixlore.dev>
References: <436432@nixpkgs.nixlore.dev> <436432.patch.063267b71192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436432#discussion_r2315935397
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -32,6 +32,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
>    inputs.nixpkgs.url = "https://channels.nixos.org/nixos-25.05/nixexprs.tar.xz";
>    ```
>  
> +- Syncthing has been updated to version 2.0.0.

unless this PR is being backported, this note should go into the 25.11 release document.
