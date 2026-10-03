From: "elisaado" <elisaado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Sat, 03 Oct 2026 12:52:45 +0000
Message-ID: <569341.c5969351171@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#issuecomment-5969351171
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An `env.NIX_CFLAGS_COMPILE = "-Wno-error=free-nonheap-object -Wno-error=maybe-uninitialized";` to fix the gdbuspp build would work but would still leave the openvpn build failing
