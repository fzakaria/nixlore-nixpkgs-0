From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Thu, 23 Oct 2025 09:26:22 +0000
Message-ID: <454243.c3435934518@nixpkgs.nixlore.dev>
In-Reply-To: <454243@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#issuecomment-3435934518
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering if the package name `katai-struct-cpp-stl-runtime` is good?
Shouldn't it be `katai-struct-cpp-runtime` only? Most cpp libs in nixpkgs have the `-cpp` suffix which is good I guess? `abseil-cpp` etc.

What is the surplus value of having `stl`? I would consider this an internal description how Katai Developer name this lib, but from the outside, its just the Katai "runtime" cpp library
