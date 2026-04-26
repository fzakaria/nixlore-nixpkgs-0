From: "lace-wing" <lace-wing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Sun, 26 Apr 2026 19:56:20 +0000
Message-ID: <513019.c4322873025@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4322873025
X-GitHub-Login: lace-wing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix identified in #513543 fixes the hang. Likely somewhere in its shell hook it got into suspense and never recovered.
