From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: do not install .bat files, even on WSL
Date: Mon, 08 Dec 2025 16:50:36 +0000
Message-ID: <468779.c3628000938@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779#issuecomment-3628000938
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.
However, the idea is to not have a breaking change whenever composer changes something in how the `vendor/`-directory looks like, so a clear win IMHO.
