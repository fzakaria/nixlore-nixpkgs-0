From: "theodorton" <theodorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Thu, 13 Nov 2025 10:06:01 +0000
Message-ID: <460313.c3526933481@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3526933481
X-GitHub-Login: theodorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got different hashes on x86_64-linux and aarch64-darwin. Did not test x86_64-darwin.

Could you please share the command you used to reproduce this? I have access to `x86_64-linux` and `aarch64-darwin`, so I can try to reproduce it and fix it.

I had to make some modifications after running `update.sh` as it bumped `playwright-mcp` too aggressively and I suspect that could be related.
