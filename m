From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sat, 09 Aug 2025 19:54:16 +0000
Message-ID: <430636.c3172063285@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#issuecomment-3172063285
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 0007 is fixed upstream: https://codeberg.org/Calamares/calamares/commit/fb5af7d5da4e5e4e92a2718be0e140f3e856dd45

Looks like we need to enable the fix in [`keyboard.conf`](https://github.com/NixOS/nixpkgs/pull/430636/files#diff-02d352568d7c34476506bf46e27672abe79aa3681c26a1d0d7d92b45f4cfae79) though https://codeberg.org/Calamares/calamares/src/commit/fb5af7d5da4e5e4e92a2718be0e140f3e856dd45/src/modules/keyboard/keyboard.conf#L47
