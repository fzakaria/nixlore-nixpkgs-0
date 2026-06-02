From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stanza: 1.12.0 -> 1.12.1
Date: Tue, 02 Jun 2026 15:49:19 +0000
Message-ID: <527089.c4604160122@nixpkgs.nixlore.dev>
In-Reply-To: <527089@nixpkgs.nixlore.dev>
References: <527089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527089#issuecomment-4604160122
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked for backporting and as a security PR because the release notes mention:

> Enforce weights_only=True when loading the lemma classifier, addressing part of the security advisory [GHSA-v5jw-96jm-7h2c](https://github.com/stanfordnlp/stanza/security/advisories/GHSA-v5jw-96jm-7h2c). This should already be the default in later versions of PyTorch, but is now explicitly enforced. https://github.com/stanfordnlp/stanza/pull/1584

This probably doesn't affect NixOS, but might if some user is using an older version of PyToch.

It's also a patch/bug-fix release so it's appropriate for backporting to stable anyways.
