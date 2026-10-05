From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable strictDeps and __structuredAttrs
Date: Mon, 05 Oct 2026 20:16:29 +0000
Message-ID: <570443.c6002182629@nixpkgs.nixlore.dev>
In-Reply-To: <570443@nixpkgs.nixlore.dev>
References: <570443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570443#issuecomment-6002182629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't those be set in the main `php` derivation in `pkgs/development/interpreters/php/generic.nix` ?

Ideally, yes. Thought, it will probably require more work. And it is not enforced by CI, since it is not a top-level attribute, so we can delay it for later.
