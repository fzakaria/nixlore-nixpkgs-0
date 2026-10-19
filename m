From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-integrale: fix build with stdc++17
Date: Mon, 19 Oct 2026 19:06:32 +0000
Message-ID: <575710.c6275053219@nixpkgs.nixlore.dev>
In-Reply-To: <575710@nixpkgs.nixlore.dev>
References: <575710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575710#issuecomment-6275053219
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems this break darwin https://hydra.nixos.org/build/349475441

consider making the fix linux/gcc only
