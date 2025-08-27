From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 00:48:05 +0000
Message-ID: <437306.c3226302176@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3226302176
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, but version conflicts are much less likely to be an issue for dependants that use `buildPythonApplication` instead of `buildPythonPackage`.
