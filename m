From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-cors: actually use the current version value
Date: Wed, 17 Jun 2026 20:54:16 +0000
Message-ID: <532654.c4735307873@nixpkgs.nixlore.dev>
In-Reply-To: <532654@nixpkgs.nixlore.dev>
References: <532654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532654#issuecomment-4735307873
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I looked at upstream, and they do a version substitution in their CI.

Yeah we should convince them to use setuptools-scm, for now maybe workaround this in downstream packages with the pythonRelaxDeps thing?
