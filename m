From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0.0.6 -> 0.1.0
Date: Mon, 13 Apr 2026 15:34:25 +0000
Message-ID: <509594.c4237647516@nixpkgs.nixlore.dev>
In-Reply-To: <509594@nixpkgs.nixlore.dev>
References: <509594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509594#issuecomment-4237647516
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i see the mainProgram is now servoshell

[Servoshell](https://book.servo.org/trying/getting-servoshell.html) is the test browser and is what we already have in Nixpkgs. In this release, the [executable has been renamed](https://github.com/servo/servo/commit/1632e61ed624aab03226d1364338c40f54613b50) to avoid confusion between it and the library.

> i expected this to be only the library

AFAIK, we don't package Rust libraries in Nixpkgs.
