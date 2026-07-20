From: "MATE-linux" <MATE-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Mon, 20 Jul 2026 06:11:42 +0000
Message-ID: <543540.c5019287269@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#issuecomment-5019287269
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed strictDeps and __structuredAttrs because they were causing a build error (ln: failed to create symbolic link 'pubspec.lock' -> ''). The package builds fine without them, and the nixpkgs-vet warning is non-blocking. If you insist on having them enabled, I'm happy to look for an alternative solution, but for now the priority is to have a working package. Any advice is welcome!
