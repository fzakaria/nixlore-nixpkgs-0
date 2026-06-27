From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry-browser: init at 0.1.11
Date: Sat, 27 Jun 2026 06:58:35 +0000
Message-ID: <532910.r4584470113@nixpkgs.nixlore.dev>
In-Reply-To: <532910@nixpkgs.nixlore.dev>
References: <532910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532910#pullrequestreview-4584470113
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> ai-powered electron browser

No.

See e.g. https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package for expectations we have about security,

Electron browsers are also inherently unsafe due to less strict sandboxing, see e.g. https://www.electronjs.org/docs/latest/tutorial/security/. We are actually removing all "electron browsers" for that reason, and certainly do not want to introduce new ones.
