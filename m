From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: fix build in darwin sandbox
Date: Wed, 23 Sep 2026 08:21:08 +0000
Message-ID: <565882.c5791496023@nixpkgs.nixlore.dev>
In-Reply-To: <565882@nixpkgs.nixlore.dev>
References: <565882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565882#issuecomment-5791496023
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path substitutions look appropriate. I'd like a sandboxed aarch64-darwin package build before approval, since that is the failure this fixes.

@ofborg build herdr
