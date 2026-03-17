From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: 3.1.9 -> 3.2.0
Date: Tue, 17 Mar 2026 23:27:23 +0000
Message-ID: <500277.rc2950048857@nixpkgs.nixlore.dev>
In-Reply-To: <500277.rc2937936778@nixpkgs.nixlore.dev>
References: <500277@nixpkgs.nixlore.dev> <500277.rc2937936778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500277#discussion_r2950048857
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -58,20 +58,9 @@ python3Packages.buildPythonApplication rec {
>      python-slugify
>      lxml
>      gerbonara
> +    resvg-wasi

Upstream has confirmed that these should have been optional in [#55](https://github.com/jaseg/gerbolyze/issues/55). I would strongly prefer this gets patched out, such that a native `resvg` binary is used.
