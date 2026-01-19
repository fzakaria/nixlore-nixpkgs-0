From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: fixup and make vscode work
Date: Mon, 19 Jan 2026 18:01:52 +0000
Message-ID: <481670.c3769573541@nixpkgs.nixlore.dev>
In-Reply-To: <481670@nixpkgs.nixlore.dev>
References: <481670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481670#issuecomment-3769573541
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jvanbruegge Just wanted your thoughts. Some other packages I've looked at in the past exposed their modified dependencies via a passthru, i.e. fstar here: 
https://github.com/NixOS/nixpkgs/blob/2e606f2c977dd1f6b607eccfdb57fc249ddedc23/pkgs/by-name/fs/fstar/package.nix#L111
Would it be worth doing the same here, just in case people need to/want to access the underlying packages?
