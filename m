From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nodePackages: migrate more packages from the set
Date: Sun, 09 Nov 2025 09:20:37 +0000
Message-ID: <459891.c3507797570@nixpkgs.nixlore.dev>
In-Reply-To: <459891@nixpkgs.nixlore.dev>
References: <459891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459891#issuecomment-3507797570
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on all platforms:

vimPlugins.coc-nginx
<pre>structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/57zw86mfsbl3dk9jv8gwk4gxy6ncnw21-coc-nginx-0.5.0/lib/node_modules/coc-nginx
do not know how to unpack source archive /nix/store/57zw86mfsbl3dk9jv8gwk4gxy6ncnw21-coc-nginx-0.5.0/lib/node_modules/coc-nginx</pre>
