From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd-ng: test dlopen SONAME alternatives
Date: Tue, 20 Oct 2026 18:52:41 +0000
Message-ID: <566412.c6298663823@nixpkgs.nixlore.dev>
In-Reply-To: <566412@nixpkgs.nixlore.dev>
References: <566412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566412#issuecomment-6298663823
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `makeInitrdNGTool.tests.dlopen-alternatives` with ELF fixtures covering fallback selection, SONAME preference over search-path order, and independent `DT_NEEDED` dependencies. It passes with the fix and fails with the original builder because both alternatives are copied.

Prepared with OpenAI Codex (GPT-6).
