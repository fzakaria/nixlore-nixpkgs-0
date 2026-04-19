From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Sun, 19 Apr 2026 10:10:57 +0000
Message-ID: <493396.rc3106662456@nixpkgs.nixlore.dev>
In-Reply-To: <493396.rc2842923774@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.rc2842923774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r3106662456
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.programs.google-chrome;
> +in
> +{
> +  options.programs.google-chrome = {
> +    enable = lib.mkEnableOption "Google Chrome browser";

Allowing unfree is and should be handled by the package itself rather than the module
