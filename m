From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.meshcore_ha: init at 2.1.3
Date: Fri, 03 Oct 2025 18:57:54 +0000
Message-ID: <440915.rc2403040889@nixpkgs.nixlore.dev>
In-Reply-To: <440915@nixpkgs.nixlore.dev>
References: <440915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440915#discussion_r2403040889
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/meshcore_ha/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore_ha/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildHomeAssistantComponent,
> +  ruff,

Why does this need `ruff`? I separately packaged this at https://github.com/NixOS/nixpkgs/compare/master...jpds:ha-meshcore-2.1.5 before knowing this was here (if you want to copy what I have there).
