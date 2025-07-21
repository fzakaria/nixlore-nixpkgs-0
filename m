From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Slint.slint: init at 1.12.1
Date: Mon, 21 Jul 2025 16:13:07 +0000
Message-ID: <427177.rc2219653210@nixpkgs.nixlore.dev>
In-Reply-To: <427177.patch.04299fb141d6@nixpkgs.nixlore.dev>
References: <427177@nixpkgs.nixlore.dev> <427177.patch.04299fb141d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427177#discussion_r2219653210
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix b/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Slint.slint";
> +    homepage = "https://github.com/slint-ui/slint/tree/master/editors/vscode";
> +    license = lib.licenses.gpl3Only;
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];
> +  };

Please move the `meta` attribute at the end of the expression, just like pretty much 99% of the files in `nixpkgs`.
