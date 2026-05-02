From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.ecoflow_ble: init at 0.8.5
Date: Sat, 02 May 2026 22:58:55 +0000
Message-ID: <515950.rc3177338955@nixpkgs.nixlore.dev>
In-Reply-To: <515950.rc3177332510@nixpkgs.nixlore.dev>
References: <515950@nixpkgs.nixlore.dev> <515950.rc3177332510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515950#discussion_r3177338955
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  dependencies = [
> +    ecdsa
> +    crc
> +    protobuf6
> +    pycryptodome
> +  ];

Oops, missed that. Somehow it still ran within hass without bleak.
