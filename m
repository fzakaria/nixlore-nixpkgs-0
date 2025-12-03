From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vscode-diff-nvim: move to non-generated
Date: Wed, 03 Dec 2025 16:54:15 +0000
Message-ID: <467493.rc2585908229@nixpkgs.nixlore.dev>
In-Reply-To: <467493.patch.292c2a02d67f@nixpkgs.nixlore.dev>
References: <467493@nixpkgs.nixlore.dev> <467493.patch.292c2a02d67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467493#discussion_r2585908229
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "vscode-diff.nvim";
> +  version = "1.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "esmuellert";
> +    repo = "vscode-diff.nvim";
> +    tag = "v1.6.2";
> +    sha256 = "sha256-FyfVmxX40hAk1ch1PWtNi3FszAKfDk7XKEpnZfBw4I4=";

```suggestion
    tag = "v${version}";
    hash = "sha256-FyfVmxX40hAk1ch1PWtNi3FszAKfDk7XKEpnZfBw4I4=";
```
