From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 05 Feb 2026 11:57:18 +0000
Message-ID: <452275.c3853173743@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3853173743
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the total NAR size of helix is 214.18 MiB
```
gdu --summarize /nix/store/n9da8d007ygbgsx983jr3ar3wb1fsh6q-helix-25.07.1/lib/runtime/grammars/
184.8 MiB grammars 
```

Most of the size comes from bundled grammars.

It would make sense to introduce a helix-unwrapped, similar to neovim-unwrapped, and provide a wrapped helix that allows users to configure or override which grammars are included.
