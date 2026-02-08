From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Sun, 08 Feb 2026 19:44:55 +0000
Message-ID: <435169.r3770214545@nixpkgs.nixlore.dev>
In-Reply-To: <435169@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#pullrequestreview-3770214545
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See also my (parallel and more polished) PR here: <https://github.com/NixOS/nixpkgs/pull/482845>. Use it as inspiration as you wish.

Some notes from my implementation:
- `selectSystem` helper for better error messages
- Reduced auto-patchelf dependencies by removing unused libraries in included JRE
- Test that `kotlin-lsp --help` works (JVM classpath and libraries loaded at init work)
