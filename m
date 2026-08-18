From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 17:13:16 +0000
Message-ID: <553735.c5331596151@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5331596151
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `default` is the main concern, not `example`.

Yeah I just don't see a problem with `// { default = true; }` then. Consider my :-1: more concrete then.


Not to mention I agree that even `mkEnableOption` already has issues, like lack of type-checking and the silent description pre-/suf-fix around the arg that is quite error-prone.
