From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: add patch to fix crashing on darwin
Date: Wed, 23 Jul 2025 22:46:16 +0000
Message-ID: <427036.c3110814454@nixpkgs.nixlore.dev>
In-Reply-To: <427036@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036#issuecomment-3110814454
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Hydra builds with the sandbox disabled on Darwin as a lot of derivations will fail to build with the sandbox enabled. Nix/Lix also default to disabling it on Darwin.
