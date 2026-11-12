From: "zweiler1" <zweiler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Thu, 12 Nov 2026 00:18:17 +0000
Message-ID: <530494.c6810517033@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#issuecomment-6810517033
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After now switching back to NixOS as my main OS i finally got the opportunity to revisit the packages, their builds etc. The main package, `flintc` now is dynamically linked to `llvm` etc. LLVM is no longer built from source, and no binaries are `-bin` style any more.

Both packages are marked as `-unstable-<date>` as they are built against a specific hash, and not against a version. The `0.4.3` release will still take some time, but at least the overall package structure is, as far as I can tell, done now.
