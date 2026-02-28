From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: 1.11.4 -> 1.12.1
Date: Sat, 28 Feb 2026 17:20:23 +0000
Message-ID: <493200.rc2867675406@nixpkgs.nixlore.dev>
In-Reply-To: <493200.patch.60ba07d6e4f3@nixpkgs.nixlore.dev>
References: <493200@nixpkgs.nixlore.dev> <493200.patch.60ba07d6e4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493200#discussion_r2867675406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -4,10 +4,13 @@
>    makeWrapper,
>    rustPlatform,
>    stdenv,
> +  codelldb-launch ? null,

```suggestion
  codelldb-launch,
```
This should not be null. In question use a boolean arg instead.
