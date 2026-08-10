From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifont: build from src
Date: Mon, 10 Aug 2026 06:58:43 +0000
Message-ID: <550059.c5236904000@nixpkgs.nixlore.dev>
In-Reply-To: <550059@nixpkgs.nixlore.dev>
References: <550059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550059#issuecomment-5236904000
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it necessary to change the layout of the resulting files? This broke e.g. grub (and thus installer tests).

That's how the upstream's `make install` does it and also more in sync with how our other font packages are structured.

Fix in #551023
