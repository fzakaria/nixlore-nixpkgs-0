From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Fri, 22 Aug 2025 16:51:44 +0000
Message-ID: <434327.c3215002874@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#issuecomment-3215002874
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regular freecad (qt5) build succeeded on ofborg. However, the "no pr check fails" job failed, so i'll be restarting the CI on this (meaning the successfull ofborg runs will disappear, so i am documenting those in a comment). I am building freecad-qt6 locally to see whether the wayland crash fix works correctly, and once that is done i'll merge.

Edit: never mind, ofborg is smart enough to not run again it seems? Nice.
