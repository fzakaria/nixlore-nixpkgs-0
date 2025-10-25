From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix build on Darwin by preferring frameworks
Date: Sat, 25 Oct 2025 06:57:38 +0000
Message-ID: <455458.c3446027975@nixpkgs.nixlore.dev>
In-Reply-To: <455458@nixpkgs.nixlore.dev>
References: <455458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455458#issuecomment-3446027975
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, adding `"-DCMAKE_FIND_FRAMEWORK=FIRST"` to `cmakeFlags` in place of this patch also works (at least, building `prismlauncher` works). I have no real preference on which to use, so just let me know one way or another.
