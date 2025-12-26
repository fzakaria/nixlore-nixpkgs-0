From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/vscode: add policy config option
Date: Fri, 26 Dec 2025 13:33:25 +0000
Message-ID: <474330.rc2648251368@nixpkgs.nixlore.dev>
In-Reply-To: <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev> <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330#discussion_r2648251368
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -36,6 +36,18 @@ in
> [...]
> +      default = { };
> +      example = lib.literalExpression ''
> +        {
> +          "UpdateMode" = "none";
> +          "TelemetryLevel" = "off";
> +        }
> +      '';
> +      description = "System-wide policies for VS Code in /etc/vscode/policy.json";

I'd suggest to include a link to the [upstream documentation](https://code.visualstudio.com/docs/setup/enterprise) of this feature.
