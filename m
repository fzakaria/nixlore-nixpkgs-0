From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Sat, 31 Jan 2026 18:00:36 +0000
Message-ID: <476636.c3828936508@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3828936508
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I simplified the test (there's no need to call `addbridge` by hand) and fixed the comment in `mstpd/package.nix`.

If you comment out the `mstpctl addbridge "$BRIDGE"` inside `network-interfaces.nix` you'll see that the test, indeed, fails.
