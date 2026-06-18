From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-cors: actually use the current version value
Date: Thu, 18 Jun 2026 21:20:56 +0000
Message-ID: <532654.r4528589674@nixpkgs.nixlore.dev>
In-Reply-To: <532654@nixpkgs.nixlore.dev>
References: <532654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532654#pullrequestreview-4528589674
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> we should convince them to use setuptools-scm

They already do:
* https://github.com/corydolphin/flask-cors/pull/405

Please update flask-cors to 6.0.5 instead.

Btw, in the future this will be caught by the [pythonMetadataCheckHook](https://github.com/NixOS/nixpkgs/pull/532778).
