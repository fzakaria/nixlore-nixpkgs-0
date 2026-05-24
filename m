From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: drop
Date: Sun, 24 May 2026 17:22:50 +0000
Message-ID: <523688.r4353168409@nixpkgs.nixlore.dev>
In-Reply-To: <523688@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688#pullrequestreview-4353168409
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`j2cli = with python311Packages; toPythonApplication j2cli;`

need to also be removed
