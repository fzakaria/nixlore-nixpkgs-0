From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.scheduler: init at 3.3.8; home-assistant-custom-lovelace-modules.scheduler-card: init at 4.0.13
Date: Sat, 28 Feb 2026 23:45:13 +0000
Message-ID: <491979.rc2868027173@nixpkgs.nixlore.dev>
In-Reply-To: <491979.rc2857021686@nixpkgs.nixlore.dev>
References: <491979@nixpkgs.nixlore.dev> <491979.rc2857021686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491979#discussion_r2868027173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Custom component for HA that enables the creation of scheduler entities";
> +    homepage = "https://github.com/nielsfaber/scheduler-component";
> +    changelog = "https://github.com/nielsfaber/scheduler-component/releases/tag/v${version}";
> +    maintainers = with maintainers; [ SuperSandro2000 ];
> +    license = licenses.gpl3;

Acutally Plus and the other license was wrong by accident, fixes are in https://github.com/NixOS/nixpkgs/pull/495356
