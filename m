From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tools: use the shipped man pages instead of pandoc
Date: Tue, 03 Nov 2026 12:39:42 +0000
Message-ID: <582668.c6604010519@nixpkgs.nixlore.dev>
In-Reply-To: <582668@nixpkgs.nixlore.dev>
References: <582668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582668#issuecomment-6604010519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing pandoc also reduces the critical chain quiet a bit when it comes to security updates... GHC + libs take quiet a bit to compile.
