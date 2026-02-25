From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3: 4.20728 -> 4.21128
Date: Wed, 25 Feb 2026 23:03:15 +0000
Message-ID: <494078.rc2855939723@nixpkgs.nixlore.dev>
In-Reply-To: <494078.patch.4729214a8372@nixpkgs.nixlore.dev>
References: <494078@nixpkgs.nixlore.dev> <494078.patch.4729214a8372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494078#discussion_r2855939723
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/proxmark3/default.nix b/pkgs/tools/security/proxmark3/default.nix
> @@ -31,13 +31,13 @@
> [...]
>    pname = "proxmark3";
> -  version = "4.20728";
> +  version = "4.21128";
>  
>    src = fetchFromGitHub {
>      owner = "RfidResearchGroup";
>      repo = "proxmark3";
>      rev = "v${finalAttrs.version}";

rev -> tag
