From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic updates: is passthru.updateScript actually needed?
Date: Tue, 24 Feb 2026 23:18:27 +0000
Message-ID: <480342.c3955273639@nixpkgs.nixlore.dev>
In-Reply-To: <480342@nixpkgs.nixlore.dev>
References: <480342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480342#issuecomment-3955273639
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbertels the [zapzap](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/za/zapzap/package.nix) still has the `passthru.updateScript` attribute inherited from [`buildPythonApplication`](https://github.com/NixOS/nixpkgs/blob/8ebcd159f147e450e6b9686e2963d9f539d01da3/pkgs/development/interpreters/python/mk-python-derivation.nix#L417)
