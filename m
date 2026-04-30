From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add enableHostPie option; use it for stdenv bootstrap-tools
Date: Thu, 30 Apr 2026 05:07:21 +0000
Message-ID: <514892.c4349846223@nixpkgs.nixlore.dev>
In-Reply-To: <514892@nixpkgs.nixlore.dev>
References: <514892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514892#issuecomment-4349846223
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a swing at the patchelf side too: https://github.com/NixOS/patchelf/pull/637 tracks the input's lowest LOAD `p_vaddr` and falls back to the tail-append path (the one `rewriteSectionsLibrary` already uses) when shifting would cross it.
