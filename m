From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 19:41:17 +0000
Message-ID: <463804.c3566995842@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566995842
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think about @Feyorsh's solution, I think this is a NixOS-specific issue. `libc++` does not enable such asserts by default, but NixOS enabled them in https://github.com/NixOS/nixpkgs/pull/442945. So I don't think upstream needs to do anything (but if you want to do something, you probably should do `#ifdef _LIBCPP_VERSION`, not `#ifdef __clang__`).
