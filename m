From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Sat, 31 Oct 2026 16:05:06 +0000
Message-ID: <514623.c6545816055@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-6545816055
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the license is unfree it won't be published to the binary cache anyway, so that benefit of being in nixpkgs doesn't apply to the package.

Since when is the only benefit of nixpkgs its binaray cache? That's nonsense. We have plenty of other proprietary applications in Nixpkgs for good reason.

> Also there's no companion NixOS module that would add something on top.

Since when is that a requirement for packages? We have plenty of packages with no NixOS module. Mostly because they don't need one. What would a NixOS module for an LSP even do?

> Once/If JetBrains releases full kotlin-lsp sources, we can start over with a from source build that hopefully has an open source license. Until then people who really need the package can just copy the drv to their configs.

Vetoed. You're free to voice your dislike of unfree software as such (though even then, please do so elsewhere; it's not really on topic here tbh.) but please do not imply that there's a policy against free software – there isn't.

***

@bew are you still interested in maintaining this?

@imnotpoz would you like to help out too?
