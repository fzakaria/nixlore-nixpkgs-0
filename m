From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Wed, 25 Feb 2026 07:32:38 +0000
Message-ID: <491451.r3852417026@nixpkgs.nixlore.dev>
In-Reply-To: <491451@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#pullrequestreview-3852417026
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure why a shell wrapper is being used.

Because `wrapGAppsHook*` will propagate the shell-based `makeWrapper`. If we're not going to use the gapps wrapper on darwin, then the hook shouldn't be added on darwin.
