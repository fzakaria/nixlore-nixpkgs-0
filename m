From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.clr: add $out/lib to libamdhip64.so's rpath
Date: Tue, 24 Feb 2026 22:05:13 +0000
Message-ID: <493411.c3954989738@nixpkgs.nixlore.dev>
In-Reply-To: <493411@nixpkgs.nixlore.dev>
References: <493411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493411#issuecomment-3954989738
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built for gfx906, seems to have fixed the issues I was seeing without manually setting LD_LIBRARY_PATH. Thanks!
