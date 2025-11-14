From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.python-jsonrpc-server: drop"
Date: Fri, 14 Nov 2025 05:21:29 +0000
Message-ID: <461423.c3530879680@nixpkgs.nixlore.dev>
In-Reply-To: <461423@nixpkgs.nixlore.dev>
References: <461423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461423#issuecomment-3530879680
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would agree with @amadaluzia , this package was dropped for a slew of technical reasons (including being unmaintained and unused), with agreement from its maintainer and at least 2 SC members arbitrating. 

@Lillecarl , given your [passionate stance](https://github.com/NixOS/nixpkgs/pull/460711#issuecomment-3528762196) on keeping politics out of nixpkgs , could you provide some insight into the technical reasons for reverting this ?

edit: I'd also note that a maintained fork of this project [already exists in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/python-lsp-jsonrpc/default.nix)  under a similar name.
