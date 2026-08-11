From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmtron: init at 0.3.0
Date: Tue, 11 Aug 2026 18:55:49 +0000
Message-ID: <550833.rc3760846159@nixpkgs.nixlore.dev>
In-Reply-To: <550833.patch.d3b960f42b72@nixpkgs.nixlore.dev>
References: <550833@nixpkgs.nixlore.dev> <550833.patch.d3b960f42b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550833#discussion_r3760846159
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmtron/package.nix b/pkgs/by-name/fm/fmtron/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-/DFE5MqLBBMqsq/fSYGf3Sk4yJaSZRyvDCIuDthDeO8=";
> +
> +  meta = {
> +    description = "CLI tool to format RON files";
> +    homepage = "https://github.com/barafael/fmtron";
> +    license = with lib.licenses; [
> +      mit
> +    ];

```suggestion
    license = lib.licenses.mit;
```
You only *really* need lists when the licensing situation is complicated.
