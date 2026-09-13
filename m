From: "Sm00shed" <Sm00shed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-09-18, pdfjs: init at 6.3.289, skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Sun, 13 Sep 2026 16:26:12 +0000
Message-ID: <562350.c5654517334@nixpkgs.nixlore.dev>
In-Reply-To: <562350@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350#issuecomment-5654517334
X-GitHub-Login: Sm00shed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schembriaiden @fgaz Might be worth trying aarch64-darwin as well: Ladybird CI builds and tests macOS arm64 on every PR, and the broken flag here only comes from the default SDK 14.4. Adding apple-sdk_15 plus darwinMinVersionHook "15.4" (both lower bounds, nixpkgs picks the highest) fixed it in my flake on x86_64-darwin.
