From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix building with gcc.arch alderlake
Date: Sat, 06 Sep 2025 17:51:45 +0000
Message-ID: <440281.c3262805929@nixpkgs.nixlore.dev>
In-Reply-To: <440281@nixpkgs.nixlore.dev>
References: <440281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440281#issuecomment-3262805929
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into another build failure now with `python3.13-pytest-xdist-3.8.0` preventing from vectorchord from building. Its just a test failure, which I seem to run into pretty often with gcc.arch set, and it usually pretty easy to patch. However, It will probably take me a week before I have time to track this down and patch it before being able to test the vectorchord build.
