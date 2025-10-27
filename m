From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Mon, 27 Oct 2025 19:37:15 +0000
Message-ID: <455760.r3385116715@nixpkgs.nixlore.dev>
In-Reply-To: <455760@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#pullrequestreview-3385116715
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks about as sensible to me as this can get when it’s still relying on an impure Xcode.

I wonder if we still need to `-DMACOS_X_DARWIN` in the Makefile. Seems like that should get set automatically. Also don’t fully understand the `auto/osdef.h` patch.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
