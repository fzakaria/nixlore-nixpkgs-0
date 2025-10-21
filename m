From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Tue, 21 Oct 2025 07:46:56 +0000
Message-ID: <450240.c3425235216@nixpkgs.nixlore.dev>
In-Reply-To: <450240@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#issuecomment-3425235216
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made `export JULIA_TEST_USE_MULTIPLE_WORKERS=ture` conditional for `isLinux` in `julia-bin` (defaults to false upstream if not set and should disable Distributed and `addproc` functionality), ofborg built both Julias on Linux yesterday so fingers crossed

upd: it didn't work for Darwin either, suggestions welcomed
