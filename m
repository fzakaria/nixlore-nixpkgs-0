From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.sws12500: init at 1.6.6
Date: Sun, 09 Nov 2025 03:45:45 +0000
Message-ID: <454998.rc2507586891@nixpkgs.nixlore.dev>
In-Reply-To: <454998.patch.c7b369c0084b@nixpkgs.nixlore.dev>
References: <454998@nixpkgs.nixlore.dev> <454998.patch.c7b369c0084b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454998#discussion_r2507586891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/sws12500/package.nix b/pkgs/servers/home-assistant/custom-components/sws12500/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  fetchFromGitHub,
> +  buildHomeAssistantComponent,
> +}:
> +
> +buildHomeAssistantComponent rec {
> +  owner = "schizza";
> +  domain = "sws12500";
> +  version = "1.6.6";

```suggestion
  version = "1.6.10";
```
