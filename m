From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Fri, 01 Aug 2025 19:36:07 +0000
Message-ID: <430184.c3145580109@nixpkgs.nixlore.dev>
In-Reply-To: <430184@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#issuecomment-3145580109
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm

We need some way to express "this is only compatible with the MinGW ABI" because right now every package that uses `platforms.windows` is currently asserting that it is compatible with the MSVC ABI. It is basically the difference between musl and GLibc on Linux.
