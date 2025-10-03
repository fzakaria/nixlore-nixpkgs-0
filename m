From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.pranaygp.vscode-css-peek: init at 4.4.3
Date: Fri, 03 Oct 2025 00:15:05 +0000
Message-ID: <448099.rc2400435851@nixpkgs.nixlore.dev>
In-Reply-To: <448099.patch.344edf9368ca@nixpkgs.nixlore.dev>
References: <448099@nixpkgs.nixlore.dev> <448099.patch.344edf9368ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448099#discussion_r2400435851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix b/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    publisher = "pranaygp";
> +    name = "vscode-css-peek";
> +    version = "4.4.3";
> +    hash = "ha256-oY+mpDv2OTy5hFEk2DMNHi9epFm4Ay4qi0drCXPuYhU=";
> +  };
> +
> +  meta = {
> +    description = "Allow peeking to css ID and class strings as definitions from html files to respective CSS. Allows peek and goto definition.";

```suggestion
    description = "Allow peeking to css ID and class strings as definitions from html files to respective CSS";
```
