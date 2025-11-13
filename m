From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Thu, 13 Nov 2025 00:07:17 +0000
Message-ID: <459651.c3524432044@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3524432044
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems like a more general `overrideAttrs` issue; can I suggest opening a separate issue for `overrideAttrs` argument validation?

There's nothing to solve. `overrideAttrs` exists to override the attrs passed to mkDerivation. And mkDerivation allows passing arbitrary attrs.
