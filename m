From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 21:38:12 +0000
Message-ID: <442206.c3286923137@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286923137
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess netgen (Python3Packages.netgen-mesher) will be an example.
All those python packages converted from toPythonModule will likely have binary with hardcoded python interpreter.
