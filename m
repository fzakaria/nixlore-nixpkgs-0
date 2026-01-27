From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Tue, 27 Jan 2026 22:10:05 +0000
Message-ID: <477313.c3807776517@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#issuecomment-3807776517
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently found out that [`overrideAttrs` is discouraged within Nixpkgs](https://github.com/NixOS/nixpkgs/blob/f99cf32326d56c05d07fda05e6033da3baac301b/pkgs/README.md#overrideattrs-and-overridepythonattrs) (oops).

The problem is that CyPari is not compatible with PARI 2.17 (at least not yet) so perhaps there ought to be a new `pari_2_15` top-level attribute. I think it is still worth merging this without dealing with this problem though.
