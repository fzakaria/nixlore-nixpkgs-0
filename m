From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown-or-switch: init at 1.1.3
Date: Sun, 01 Mar 2026 00:55:12 +0000
Message-ID: <447227.rc2868091727@nixpkgs.nixlore.dev>
In-Reply-To: <447227@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227#discussion_r2868091727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shutdown_or_switch/package.nix b/pkgs/by-name/sh/shutdown_or_switch/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "shutdown_or_switch";
> +  version = "1.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Davide-sd";
> +    repo = "shutdown_or_switch";
> +    rev = "3e426e40364fdc8f759957105b207bfa4b210b19";

```suggestion
    tag = "v${1.1.3}";
```
