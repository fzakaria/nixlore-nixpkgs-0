From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter.allGrammars: exclude broken grammars
Date: Sun, 21 Dec 2025 05:33:26 +0000
Message-ID: <472705.c3678478685@nixpkgs.nixlore.dev>
In-Reply-To: <472705@nixpkgs.nixlore.dev>
References: <472705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472705#issuecomment-3678478685
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you update emacs packages to use allGrammars instead of builtGrammars? This way there's no need to filter there again.

Done.

With #471954 closed this is ready for review (but if #472724 is merged this would become low-priority again as there would no longer be any grammars marked broken).
