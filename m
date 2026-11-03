From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: remove references from --version outputs to reduce closure size
Date: Tue, 03 Nov 2026 02:22:53 +0000
Message-ID: <582120.c6593792867@nixpkgs.nixlore.dev>
In-Reply-To: <582120@nixpkgs.nixlore.dev>
References: <582120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582120#issuecomment-6593792867
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to the same patching method as `pdns` package, and added `python3` package to disallowedReferences to avoid future regression.
