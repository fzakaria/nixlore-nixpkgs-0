From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Fri, 21 Nov 2025 21:29:31 +0000
Message-ID: <463538.c3564648993@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538#issuecomment-3564648993
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True. The ZHF reference and label should come off as this didn't show up as a Hydra failure. (I know it sounds pedantic; it's a technicality that other reviewers will notice and ask you to fix.)

~~If I'm not mistaken, this would show up as a failure of `nixos.tests.open-webui` on Hydra.~~

Nevermind, open-webui is unfree, so Hydra won't even attempt to build it. So you're right. Thanks.

> Re: Renaming this PR to reference `open-webui.tests`, that's a good question and your title is correct as is. You may want to amend the description to describe the source of the breakage (`backend/open_webui/retrieval/utils.py` depending on obsolete langchain internals, which causes both the a crash at runtime and the passthru tests to fail).

I updated the description to clarify this.
