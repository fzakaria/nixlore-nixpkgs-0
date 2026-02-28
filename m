From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: 1.11.4 -> 1.12.1
Date: Sat, 28 Feb 2026 17:29:02 +0000
Message-ID: <493200.rc2867683352@nixpkgs.nixlore.dev>
In-Reply-To: <493200.rc2867675406@nixpkgs.nixlore.dev>
References: <493200@nixpkgs.nixlore.dev> <493200.rc2867675406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493200#discussion_r2867683352
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -4,10 +4,13 @@
>    makeWrapper,
>    rustPlatform,
>    stdenv,
> +  codelldb-launch ? null,

I've added `standalone` arg
