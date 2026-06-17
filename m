From: "Chaxiraxi" <Chaxiraxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.26 -> 1.0.61
Date: Wed, 17 Jun 2026 09:00:45 +0000
Message-ID: <531383.c4727918886@nixpkgs.nixlore.dev>
In-Reply-To: <531383@nixpkgs.nixlore.dev>
References: <531383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531383#issuecomment-4727918886
X-GitHub-Login: Chaxiraxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please set meta.sourceProvenance

Isn't the package built from source ? 🤔
https://github.com/NixOS/nixpkgs/blob/21291569b82686b5820bd087216156d7f4ebd0ad/pkgs/README.md?plain=1#L500
I can add the `fromSource` provenance if it's really needed but I thought this won't be necessary especially since the current package doesn't include it and the package is sourced from GitHub.
