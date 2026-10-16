From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 16 Oct 2026 13:14:18 +0000
Message-ID: <567684.rc4295032296@nixpkgs.nixlore.dev>
In-Reply-To: <567684.rc4294337289@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.rc4294337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4295032296
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
> @@ -105,12 +108,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      starlette
>      ];
>      openai = [ openai ];
>      server = [
>        authlib
>        cyclopts
>        griffelib
> +      joserfc

it is: https://github.com/PrefectHQ/fastmcp/blob/v4.0.0/fastmcp_slim/pyproject.toml#L99

note: at this time nixpkgs fastmcp is at 3.4.7 on current master (abbfb5456e111a2459a50d02a0f1b087e1ce37da)
