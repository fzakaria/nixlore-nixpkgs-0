From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 26.02 -> 26.02.2
Date: Wed, 11 Mar 2026 22:43:27 +0000
Message-ID: <498655.c4042706913@nixpkgs.nixlore.dev>
In-Reply-To: <498655@nixpkgs.nixlore.dev>
References: <498655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498655#issuecomment-4042706913
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing `ln -s ${boringssl.out}/lib build` to `ln -s ${boringssl.out}/lib lib` resolved the issue for me in #499052. This should also allow us to just get rid of the wrapper entirely.
