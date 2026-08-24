From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Mon, 24 Aug 2026 18:02:17 +0000
Message-ID: <504200.c5399291682@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5399291682
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just heavily cut down the branding config options, enabled freeform on more submodules and removed a few unimportant config options. When you agree, I’ll squash the commits. I added a link to the project’s example env so people can discover all options.

Another place where I could technically remove things is the policies section but there is no documentation so you can only find them by looking at a generated config. Therefore I would keep it.
