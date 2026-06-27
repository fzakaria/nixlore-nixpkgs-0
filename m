From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.redisvl: enable `checkPhase` aspect in build
Date: Sat, 27 Jun 2026 09:20:51 +0000
Message-ID: <535851.c4816358177@nixpkgs.nixlore.dev>
In-Reply-To: <535851@nixpkgs.nixlore.dev>
References: <535851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535851#issuecomment-4816358177
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the enablement of the tests depends on #526088 and a slight modification of the `redisTestHook`.

Edit: It seems like it requires a running docker deamon so this isn't actually going to work.
