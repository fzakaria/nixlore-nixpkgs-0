From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: preserve stdenv adapter composition
Date: Thu, 13 Aug 2026 22:06:12 +0000
Message-ID: <552016.c5286943357@nixpkgs.nixlore.dev>
In-Reply-To: <552016@nixpkgs.nixlore.dev>
References: <552016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552016#issuecomment-5286943357
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full disclosure, I maintain the ccache package but I don't use the ccacheStdenv or nixos module functionality, so I haven't and probably won't test this.

This reminds me of other composition issues such as https://github.com/NixOS/nixpkgs/pull/376988, so maybe there's a more general solution for stdenv / cc composition. Not saying that I would block your fix here on that, a narrow fix is fine by me.
