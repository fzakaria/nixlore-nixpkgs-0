From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: state benefit of fixed point arguments
Date: Wed, 01 Jul 2026 17:35:56 +0000
Message-ID: <537499.rc3507956943@nixpkgs.nixlore.dev>
In-Reply-To: <537499.patch.8a2f69744c6c@nixpkgs.nixlore.dev>
References: <537499@nixpkgs.nixlore.dev> <537499.patch.8a2f69744c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537499#discussion_r3507956943
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

Sadly, `version` and `src` are not the best example for overridability, as you'll still need to manually override `src` (or at least, override `src.hash`) when the inherited `version` changes. It's possible that talking about "overridability" next to this example could give the wrong impression about `src`.

Not saying we should change anything, though — it's important to keep this example simple — I'm just saying that the "overridability" aspect of fixpoint-args really comes into its own with more interconnected attributes, like `makeWrapperArgs` and the like.
