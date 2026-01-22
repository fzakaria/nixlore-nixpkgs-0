From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.breeze: split out lib and bin outputs
Date: Thu, 22 Jan 2026 17:30:58 +0000
Message-ID: <482454.c3785712362@nixpkgs.nixlore.dev>
In-Reply-To: <482454@nixpkgs.nixlore.dev>
References: <482454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482454#issuecomment-3785712362
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two binaries in `result-bin`, plugins in `result-lib`, and everything else (wallpapers, icons, desktop entries, etc.) stays in `result`. `result-qt5` and `result-dev` should be unaffected.
