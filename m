From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: 4.0.5 -> 4.0.6
Date: Sat, 11 Oct 2025 20:26:43 +0000
Message-ID: <450722.c3393639313@nixpkgs.nixlore.dev>
In-Reply-To: <450722@nixpkgs.nixlore.dev>
References: <450722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450722#issuecomment-3393639313
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmakeFlags = [ "-DCOIN_USE_CPACK=OFF" ]; is redundant now and can be removed.

cc @LordGrimmauld  for testing with freecad.
