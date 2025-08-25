From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Mon, 25 Aug 2025 00:26:12 +0000
Message-ID: <435576.rc2296872941@nixpkgs.nixlore.dev>
In-Reply-To: <435576.patch.8ffe606188d6@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev> <435576.patch.8ffe606188d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#discussion_r2296872941
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -7,70 +7,68 @@
> [...]
>      # Disables sandbox tests which want to access /usr/bin/touch
> -    CODEX_SANDBOX = "seatbelt";
> +    export CODEX_SANDBOX=seatbelt
>      # Skips tests that require networking
> -    CODEX_SANDBOX_NETWORK_DISABLED = 1;
> -  };
> +    export CODEX_SANDBOX_NETWORK_DISABLED=1
> +    # Required by  ui_snapshot_add_details and ui_snapshot_update_details_with_rename

```suggestion
    # Required by ui_snapshot_add_details and ui_snapshot_update_details_with_rename
```
