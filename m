From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maak: init at 0.12.2
Date: Fri, 23 Oct 2026 21:45:39 +0000
Message-ID: <577832.c6375372162@nixpkgs.nixlore.dev>
In-Reply-To: <577832@nixpkgs.nixlore.dev>
References: <577832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577832#issuecomment-6375372162
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 0.12.2, which fixes `maak --version` and `maak --help` failing outside a directory with a Maak file in it — the launcher used to demand `./maak.scm` before Guile ever saw the arguments. The install check now runs `maak --version` from an empty directory instead of from the unpacked source, so the property the PR relies on is the one it tests.
