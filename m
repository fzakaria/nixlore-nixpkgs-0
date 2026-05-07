From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.ecoflow_ble: init at 0.8.5
Date: Thu, 07 May 2026 16:54:00 +0000
Message-ID: <515950.rc3203218884@nixpkgs.nixlore.dev>
In-Reply-To: <515950.rc3178868089@nixpkgs.nixlore.dev>
References: <515950@nixpkgs.nixlore.dev> <515950.rc3178868089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515950#discussion_r3203218884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-hqwsoG8BkB16zR5MX3NNltEQAZR0ZhVFNXSqDsvep+0=";
> +  };
> +
> +  dependencies = [
> +    bleak
> +    bleak-retry-connector
> +    ecdsa

Hmmm, from my perspective alright, I guess 😅
