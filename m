From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.msjsdiag.vscode-react-native: init at 1.13.0
Date: Mon, 04 Aug 2025 13:11:27 +0000
Message-ID: <430914.rc2251445307@nixpkgs.nixlore.dev>
In-Reply-To: <430914.patch.1bc8dda9f6ac@nixpkgs.nixlore.dev>
References: <430914@nixpkgs.nixlore.dev> <430914.patch.1bc8dda9f6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430914#discussion_r2251445307
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/msjsdiag.vscode-react-native/default.nix b/pkgs/applications/editors/vscode/extensions/msjsdiag.vscode-react-native/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/microsoft/vscode-react-native/releases";
> +    description = "Development environment for React Native projects for Visual Studio Code";
> +    downloadPage = "https://marketplace.visualstudio.com/items?itemName=msjsdiag.vscode-react-native";
> +    license = lib.licenses.mit;
> +    maintainers = [lib.maintainers.guhou];

and format with nixfmt v1.0.0
