From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: rocblaslt error: Cannot read TensileLibrary_lazy_gfx1100.dat: No such file or directory
Date: Sun, 17 Aug 2025 00:26:28 +0000
Message-ID: <434280.c3193998948@nixpkgs.nixlore.dev>
In-Reply-To: <434280@nixpkgs.nixlore.dev>
References: <434280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434280#issuecomment-3193998948
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't understand why neither of those worked to convince it to stop trying to use hipblaslt.

May be fixed with #427944, it expands the hipblaslt target list https://github.com/NixOS/nixpkgs/pull/427944/files#diff-3aef54e7abd927fd4ad0275db895ff312af13199bf95798d5c976c34873ab607R41-R54
