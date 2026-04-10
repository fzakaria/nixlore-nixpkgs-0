From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_2.3.0-rolling-2026-02-28_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-04-15?=
Date: Fri, 10 Apr 2026 15:19:00 +0000
Message-ID: <505671.c4224789291@nixpkgs.nixlore.dev>
In-Reply-To: <505671@nixpkgs.nixlore.dev>
References: <505671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505671#issuecomment-4224789291
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just added the JSON library to the wrapper that happening to all scripts since it seemed like things would possibly get more confusing to have an if branching statement in there. I’m not sure if this is too wide of a net.

That doesn't work since `find "$out/share/h2o" -type f -executable` looks for executables in `$out/share`, not in `$out/bin` so `$out/bin/h2olog` isn't included in there.
