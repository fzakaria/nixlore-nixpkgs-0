From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Mon, 22 Dec 2025 17:47:56 +0000
Message-ID: <473153.c3683144025@nixpkgs.nixlore.dev>
In-Reply-To: <473153@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#issuecomment-3683144025
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uniformity is generally good… although I would like to keep LuaJIT use on Linux, but hopefully it is not too complicated with CMake either.

(I don't want to touch macOS, but uniformity in general increases the chances it will just keep working)
