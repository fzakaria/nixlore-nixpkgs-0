From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: include darwin and BSD deps
Date: Wed, 11 Mar 2026 20:07:02 +0000
Message-ID: <498631.rc2920720454@nixpkgs.nixlore.dev>
In-Reply-To: <498631.rc2915406526@nixpkgs.nixlore.dev>
References: <498631@nixpkgs.nixlore.dev> <498631.rc2915406526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498631#discussion_r2920720454
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -3,16 +3,22 @@
>    stdenv,
>    fetchFromGitHub,
>    fetchpatch,
> -  cmake,
> +  avahi,
> +  avahiSupport ? false,

> service discovery doesnt seem like its core to direwolf's functionality.

Generally the default package in nixpkgs is one that includes all optional functionality unless there's a good reason not to (such as bringing in a large dependency or an unfree one). It's certainly not core functionality, but it is optional functionality that would otherwise not be present.
