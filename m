From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Sat, 24 Jan 2026 08:45:34 +0000
Message-ID: <482743.c3794242842@nixpkgs.nixlore.dev>
In-Reply-To: <482743@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-3794242842
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`builtins.hasFile` is not a thing it seems. Proposed a cleanup as:
- https://github.com/NixOS/nixpkgs/pull/483299
