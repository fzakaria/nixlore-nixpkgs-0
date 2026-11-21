From: "Takishima" <Takishima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: move static libraries to the static output
Date: Sat, 21 Nov 2026 01:06:29 +0000
Message-ID: <591069.c7054797652@nixpkgs.nixlore.dev>
In-Reply-To: <591069@nixpkgs.nixlore.dev>
References: <591069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591069#issuecomment-7054797652
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is usually solved with a `static` output rather than putting them in the dev output.

I considered this but decided against it to keep the changes simple and minimal with regards to patching the installed CMake files. 
I’ll try to do it the static output way and will push it to this branch if that works
