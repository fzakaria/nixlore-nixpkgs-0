From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solhint: init at 6.0.0
Date: Sun, 20 Jul 2025 12:39:33 +0000
Message-ID: <426905.rc2217793847@nixpkgs.nixlore.dev>
In-Reply-To: <426905.patch.7486ea0da1f1@nixpkgs.nixlore.dev>
References: <426905@nixpkgs.nixlore.dev> <426905.patch.7486ea0da1f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426905#discussion_r2217793847
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solhint/package.nix b/pkgs/by-name/so/solhint/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = {
> +    description = "Linter for solidity code";
> +    homepage = "https://github.com/protofire/solhint";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ rookeur ];
> +    mainProgram = "solhint";
> +  };
> +}

```suggestion
})
```
