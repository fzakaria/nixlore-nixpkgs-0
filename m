From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown-or-switch: init at 1.1.3
Date: Fri, 03 Oct 2025 15:50:07 +0000
Message-ID: <447227.rc2402441447@nixpkgs.nixlore.dev>
In-Reply-To: <447227@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227#discussion_r2402441447
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shutdown_or_switch/package.nix b/pkgs/by-name/sh/shutdown_or_switch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "shutdown_or_switch";
> +  version = "unstable-2025-09-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "Davide-sd";
> +    repo = "shutdown_or_switch";
> +    rev = "master";
> +    sha256 = "sha256-NbZyQu23gr0O1QHbhLbcaTXV6t639akW9PF0Jq4Sc3Y=";

```suggestion
    hash = "sha256-NbZyQu23gr0O1QHbhLbcaTXV6t639akW9PF0Jq4Sc3Y=";
```
