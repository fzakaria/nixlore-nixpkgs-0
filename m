From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation-highlighter: set pname and version
Date: Sat, 31 Jan 2026 23:49:49 +0000
Message-ID: <484199.rc2750209401@nixpkgs.nixlore.dev>
In-Reply-To: <484199.patch.026bdf057c11@nixpkgs.nixlore.dev>
References: <484199@nixpkgs.nixlore.dev> <484199.patch.026bdf057c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484199#discussion_r2750209401
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/documentation-highlighter/default.nix b/pkgs/misc/documentation-highlighter/default.nix
> @@ -1,6 +1,9 @@
>  { lib, runCommand }:
>  runCommand "documentation-highlighter"
>    {
> +    pname = "documentation-highlighter";

Stupid question: why not use the first argument given to `runCommand` as `pname`?
