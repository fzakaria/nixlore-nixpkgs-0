From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.econet300: init at 1.3.0
Date: Mon, 10 Aug 2026 22:58:01 +0000
Message-ID: <551269.rc3754043875@nixpkgs.nixlore.dev>
In-Reply-To: <551269.patch.d4969380d2b4@nixpkgs.nixlore.dev>
References: <551269@nixpkgs.nixlore.dev> <551269.patch.d4969380d2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551269#discussion_r3754043875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-E5C0onRXNlzxwqz/Z653CRi/xT8FA+uOWiwOX3rkdlg=";
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/releases/tag/v${finalAttrs.version}";
> +    description = "Home Assistant component for Plum ecoNET300 devices";
> +    homepage = "https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration";
> +    maintainers = with lib.maintainers; [ implr ];

If there is no license, it is unfree
