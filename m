From: "sebastian-zm" <sebastian-zm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Mon, 27 Oct 2025 16:09:23 +0000
Message-ID: <454818.c3452112290@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3452112290
X-GitHub-Login: sebastian-zm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently for tests to pass you do need bash as a build input, but nothing else is really necessary. For me the `nix-build -A python3Packages.kaleido.passthru.tests.kaleido` passes with adding bash as build input and substituting the ls -s with an ln -s
