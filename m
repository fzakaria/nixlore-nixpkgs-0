From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation-highlighter: set pname and version
Date: Sun, 01 Feb 2026 02:21:01 +0000
Message-ID: <484199.rc2750410576@nixpkgs.nixlore.dev>
In-Reply-To: <484199.rc2750209401@nixpkgs.nixlore.dev>
References: <484199@nixpkgs.nixlore.dev> <484199.rc2750209401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484199#discussion_r2750410576
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/documentation-highlighter/default.nix b/pkgs/misc/documentation-highlighter/default.nix
> @@ -1,6 +1,9 @@
>  { lib, runCommand }:
>  runCommand "documentation-highlighter"
>    {
> +    pname = "documentation-highlighter";

Because we have locations where we add version, file extension, and other things to it, which should not be part of pname.
