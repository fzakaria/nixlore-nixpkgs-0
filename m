From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Fix build with clang >= 21
Date: Mon, 08 Dec 2025 06:36:29 +0000
Message-ID: <468560.c3625251488@nixpkgs.nixlore.dev>
In-Reply-To: <468560@nixpkgs.nixlore.dev>
References: <468560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468560#issuecomment-3625251488
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding stdenv.hasCC && to the front of the conditional it but to no avail. Is that good enough?
