From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: use toFile instead of passAsFile
Date: Mon, 23 Mar 2026 20:47:42 +0000
Message-ID: <502719.c4113610215@nixpkgs.nixlore.dev>
In-Reply-To: <502719@nixpkgs.nixlore.dev>
References: <502719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502719#issuecomment-4113610215
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of the effort of preparing nixpkgs for `__structuredAttrs` to be enabled by default in the future. `passAsFile` doesn't work with `__structuredAttrs`, so I'm trying to replace as many blockers as possible with an alternative.
