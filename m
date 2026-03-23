From: "mfocko" <mfocko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Mon, 23 Mar 2026 09:48:59 +0000
Message-ID: <485993.rc2973942016@nixpkgs.nixlore.dev>
In-Reply-To: <485993.rc2824503169@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev> <485993.rc2824503169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#discussion_r2973942016
X-GitHub-Login: mfocko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest
> +  ];
> +
> +  meta = {
> +    homepage = "https://testing-farm.io/";
> +    changelog = "https://gitlab.com/testing-farm/cli/-/releases/{src.tag}";

Resolved.
