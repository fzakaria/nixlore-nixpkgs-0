From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Thu, 02 Jul 2026 08:21:39 +0000
Message-ID: <529840.c4863681069@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840#issuecomment-4863681069
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at how the helix derivation works, it takes the tree-sitter grammars scope and then applies an overlay which locks the versions to the exact versions defined in the upstream `languages.toml` file. Changing a tree-sitter grammar version doesn't affect what version helix uses.
