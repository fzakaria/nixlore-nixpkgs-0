From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.128 -> 6.4.130
Date: Thu, 30 Apr 2026 05:23:04 +0000
Message-ID: <514951.rc3165797947@nixpkgs.nixlore.dev>
In-Reply-To: <514951.patch.aeb63ecb6b7d@nixpkgs.nixlore.dev>
References: <514951@nixpkgs.nixlore.dev> <514951.patch.aeb63ecb6b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514951#discussion_r3165797947
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -18,13 +18,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "metasploit-framework";
> -  version = "6.4.128";
> +  version = "6.4.130";

The PR description requests linking to an upstream changelog (or describing notable changes) for package updates, but none is provided. Please add a brief summary and a link to the upstream release notes / compare view for 6.4.128 -> 6.4.130 so reviewers can assess potential breakage.
