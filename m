From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 26 May 2026 23:09:59 +0000
Message-ID: <517991.c4549785847@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4549785847
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they basically tightly coupled the TPM operations and the key loading.

I see what credentials seem to do now, that's more along the lines of what I expected. Thanks for the explanation.

An aside, here's where issues with [libzfs_core were discussed](https://despairlabs.com/blog/posts/2025-03-12-we-should-improve-libzfs-somewhat/#the-sparklesnewsparkles-application-interface-libzfs_core) - IMO it's kind of a similar situation to the Nix C/C++ API stability story 😅
