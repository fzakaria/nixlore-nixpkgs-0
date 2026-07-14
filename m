From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: do not match pkgs.openresty as some modules like brotli add buildInputs
Date: Tue, 14 Jul 2026 11:12:47 +0000
Message-ID: <540905.c4968522314@nixpkgs.nixlore.dev>
In-Reply-To: <540905@nixpkgs.nixlore.dev>
References: <540905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540905#issuecomment-4968522314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how this diff without any explanation is a helpful description. Can you give a bit more context, please?

We do not want to match pkgs.openresty as some additional modules people can add (or are enabled by default like brotli) can add new entries to buildInputs which makes the comparison no longer match. Basically the commit message and I added the diff to the extended commit message as a reference to underline that. 😅
