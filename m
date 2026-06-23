From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mysql-connector-python: rename from mysql-connector
Date: Tue, 23 Jun 2026 06:08:03 +0000
Message-ID: <534028.c4776220761@nixpkgs.nixlore.dev>
In-Reply-To: <534028@nixpkgs.nixlore.dev>
References: <534028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534028#issuecomment-4776220761
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neosimsim If you want to improve the package, it should use `pyproject = true`, `build-system`, `__structuredAttrs = true`, etc.
