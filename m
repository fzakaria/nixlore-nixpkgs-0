From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop,trilium-server: 0.97.2 -> 0.98.0 | refactor
Date: Sat, 30 Aug 2025 01:00:42 +0000
Message-ID: <434791.c3238788267@nixpkgs.nixlore.dev>
In-Reply-To: <434791@nixpkgs.nixlore.dev>
References: <434791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434791#issuecomment-3238788267
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the attribute without an error message (alias) is not conformant to nixpkgs policy. We don't just silently remove packages.
