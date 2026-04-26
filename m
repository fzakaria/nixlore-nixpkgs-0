From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: 1.1.1 -> 1.2.0
Date: Sun, 26 Apr 2026 04:19:41 +0000
Message-ID: <513579.rc3142972532@nixpkgs.nixlore.dev>
In-Reply-To: <513579.patch.6517c55b32fb@nixpkgs.nixlore.dev>
References: <513579@nixpkgs.nixlore.dev> <513579.patch.6517c55b32fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513579#discussion_r3142972532
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
> @@ -18,42 +17,18 @@
>  
>  clangStdenv.mkDerivation (finalAttrs: {
>    pname = "ananicy-cpp";
> -  version = "1.1.1";
> +  version = "1.2.0";

The PR description/template asks for a changelog link or a brief summary of upstream changes for package updates, but none is provided. Please add a link to the 1.2.0 release notes/changelog (or summarize notable changes, especially anything that justifies dropping the carried patches).
