From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-credsubst: init at 0.1.0
Date: Tue, 28 Oct 2025 11:26:11 +0000
Message-ID: <456232.rc2469162053@nixpkgs.nixlore.dev>
In-Reply-To: <456232.patch.5d4760c8bb8f@nixpkgs.nixlore.dev>
References: <456232@nixpkgs.nixlore.dev> <456232.patch.5d4760c8bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456232#discussion_r2469162053
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-credsubst/package.nix b/pkgs/by-name/sy/systemd-credsubst/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-3KbO93OWJuiV8oYLSlqaj0i2x/2GwGxfQ7QwwSrfb1Y=";
> +  };
> +  cargoHash = "sha256-B2TxFgq/8z0KyL2soFwz/OqFVOVMNP7bamOXg0MuSK8=";
> +  meta = with lib; {
> +    description = "envsubst for systemd credentials";
> +    longDescription = "Substitute systemd credential references from ExecStart=/ExecStartPre= calls";
> +    homepage = "https://github.com/yaxitech/systemd-credsubst";
> +    license = licenses.asl20;

```suggestion
    license = lib.licenses.asl20;
```
