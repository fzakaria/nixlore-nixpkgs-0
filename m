From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: linux: enable 3-stage internal bootstrap for final-stage GCC
Date: Thu, 14 May 2026 00:52:16 +0000
Message-ID: <519966.c4446375173@nixpkgs.nixlore.dev>
In-Reply-To: <519966@nixpkgs.nixlore.dev>
References: <519966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519966#issuecomment-4446375173
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an intentional change; see https://github.com/NixOS/nixpkgs/pull/209870. The result we get already should be equivalent to `--enable-bootstrap`.
