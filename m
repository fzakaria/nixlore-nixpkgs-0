From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: 0.4.4 -> 0.4.8
Date: Thu, 09 Jul 2026 07:45:55 +0000
Message-ID: <539683.c4922812290@nixpkgs.nixlore.dev>
In-Reply-To: <539683@nixpkgs.nixlore.dev>
References: <539683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539683#issuecomment-4922812290
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuilds are because `python3Packages.rf-protocols` depends on prek via `nativeCheckInputs` and home-assistant depends on rf-protocols. That rf-protocols dependency on prek doesn't seem to do anything though (it's not required for tests), so it can probably simply be removed.
