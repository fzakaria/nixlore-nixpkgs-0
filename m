From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Fri, 03 Apr 2026 23:02:35 +0000
Message-ID: <506426.c4185531718@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4185531718
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some 40 dependencies, still building/testing them.

`scalar-fastapi` is failing as apparently the build includes a pytest phase that does not find any tests, however it does not seem to be relevant to this change.
