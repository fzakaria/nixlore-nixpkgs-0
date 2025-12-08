From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Fix build with clang >= 21
Date: Mon, 08 Dec 2025 06:20:58 +0000
Message-ID: <468560.c3625198353@nixpkgs.nixlore.dev>
In-Reply-To: <468560@nixpkgs.nixlore.dev>
References: <468560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468560#issuecomment-3625198353
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try doing an `assert stdenv.hasCC;` somewhere in there, or `meta.broken = !stdenv.hasCC;`. If it is indeed splicing, this will help.
