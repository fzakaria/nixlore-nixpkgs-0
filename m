From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 20:59:08 +0000
Message-ID: <442206.c3286803962@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286803962
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am switching to keep NIX_PYTHONPATH while replacing NIX_PYTHONPREFIX, NIX_PYTHONEXECUTABLE with --inherit-argv0 --resolve-argv0.

I will open another pr later.
