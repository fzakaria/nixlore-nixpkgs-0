From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: add gtk3 and gtk4 to buildInputs
Date: Fri, 19 Dec 2025 17:32:34 +0000
Message-ID: <472400.r3599466262@nixpkgs.nixlore.dev>
In-Reply-To: <472400@nixpkgs.nixlore.dev>
References: <472400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472400#pullrequestreview-3599466262
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Those are test only dependencies, Just add `(lib.mesonBool "skip_gtk_tests" finalAttrs.finalPackage.doCheck)`  to `mesonFlags` or something.
