From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 07 Mar 2026 18:22:29 +0000
Message-ID: <495303.c4017066334@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4017066334
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i now understand what you mean about the machinery being intended to propagate defaults from the consuming modules, and how that intent has led to the three existing implementations.
i think i'd be fine with ~~either of the three for now~~, tho on the first one it'd be good to document fragility issues still.

edit: since one service could have many secrets, maybe this PR would end up maybe a bit less elegant than the second one to scale it

> Maybe this contract should be renamed to "fileSecretsContract" or something like that.

having the name mention files i would consider as helping clarify scope, yeah.
