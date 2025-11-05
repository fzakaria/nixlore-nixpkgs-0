From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix versioning
Date: Wed, 05 Nov 2025 10:44:35 +0000
Message-ID: <458287.c3490468327@nixpkgs.nixlore.dev>
In-Reply-To: <458287@nixpkgs.nixlore.dev>
References: <458287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458287#issuecomment-3490468327
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> good idea to implement https://github.com/NixOS/nixpkgs/pull/433674

This fails because we have `-stable` in our version (and not in `--version` output.
