From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inngest: use upstream release binaries
Date: Sun, 04 Oct 2026 19:11:28 +0000
Message-ID: <557842.c5983419302@nixpkgs.nixlore.dev>
In-Reply-To: <557842@nixpkgs.nixlore.dev>
References: <557842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557842#issuecomment-5983419302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building from source has advantages like using a current go binary and patching security issues along the way, also applying patches specifically for NixOS is prickly. 
Micro optimizing specific packages around trying to reduce bandwidth in specific scenarios is not healthy for the maintainability of nixpkgs in a general sense.
