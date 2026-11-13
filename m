From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Fri, 13 Nov 2026 22:50:09 +0000
Message-ID: <579996.c6866884319@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-6866884319
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have added vscode extension also https://github.com/NixOS/nixpkgs/compare/master...srghma:nixpkgs:isabelle-2026-test?expand=1

I don't think this is the way to go. The vscode extension requires isabelle specific patches on top of vscodium, so it doesn't make sense to place it with the other extensions that don't require patches. You can definitely use the infrastructure elsewhere, e.g. as I've done in #567461
