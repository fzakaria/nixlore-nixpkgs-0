From: "BratishkaErik" <BratishkaErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: remove
Date: Tue, 30 Jun 2026 20:56:42 +0000
Message-ID: <536889.c4847848477@nixpkgs.nixlore.dev>
In-Reply-To: <536889@nixpkgs.nixlore.dev>
References: <536889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536889#issuecomment-4847848477
X-GitHub-Login: BratishkaErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have fork here with Zig 0.16 support:

https://github.com/BratishkaErik/ncdu

You may want to try this for meantime (I tried to avoid any changes in NCDU release, except for new Zig version support and modernizing build logic)

https://github.com/BratishkaErik/ncdu/releases/tag/v2.10.1-dev.10
(with patch that should have help https://www.github.com/void-linux/void-packages/pull/59955#issuecomment-4783076311)

or just grab patches from here if you don't trust:
https://github.com/BratishkaErik/ncdu/releases/tag/v2.10.0


Some context:
https://code.blicky.net/yorhel/ncdu/issues/276
