From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: clarify correct location of versionCheckHook
Date: Tue, 24 Nov 2026 19:38:09 +0000
Message-ID: <592654.c7142377019@nixpkgs.nixlore.dev>
In-Reply-To: <592654@nixpkgs.nixlore.dev>
References: <592654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592654#issuecomment-7142377019
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to reconcile these docs with the fact that, in buildPython*, it indeed does go in nativeCheckInputs

This shouldn't be true anymore, you should be able to use either now days.
https://github.com/NixOS/nixpkgs/blob/0b9285242ba3763f8efee31a4c4ca0af3452e86d/pkgs/development/interpreters/python/mk-python-derivation.nix#L399
