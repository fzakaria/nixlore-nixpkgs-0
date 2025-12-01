From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Mon, 01 Dec 2025 06:33:20 +0000
Message-ID: <426432.c3594767258@nixpkgs.nixlore.dev>
In-Reply-To: <426432@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#issuecomment-3594767258
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is currently duplication between foks and foks-server that might complicate updates.

two potential solutions:

- refactor common bits (src, vendoredHash, overrides) while keeping packages separate.
- merge them into a single package (assuming build times are fast, but checking closure size impact).

happy to defer to the maintainer on the best approach.
