From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Sun, 06 Dec 2026 20:03:12 +0000
Message-ID: <597281.c7463941104@nixpkgs.nixlore.dev>
In-Reply-To: <597281@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#issuecomment-7463941104
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only change that seems to be needed to build here is https://github.com/Kitware/VTK/commit/19d0752

This PR, modified to build w/ occt 8, in my personal tree: https://github.com/flaviut/nixpkgs/commit/218dabf1c88cd1440b6d4436b34c8534b19d69c3
