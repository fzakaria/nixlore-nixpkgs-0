From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: skip failing test till upstream fix
Date: Wed, 26 Nov 2025 11:22:45 +0000
Message-ID: <465116.c3580854840@nixpkgs.nixlore.dev>
In-Reply-To: <465116@nixpkgs.nixlore.dev>
References: <465116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465116#issuecomment-3580854840
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Yep, you can check the ofborg CI for Linux x86 on the PR you made (and I hastily merged... my bad 😓). Logs: https://logs.ofborg.org/?key=nixos/nixpkgs.465090&attempt_id=454d2d43-3d90-4dbd-abb0-dca0b8328955

Basically some tests are failing nondeterministically. Upstream is aware and looking into it. Discussion here: https://github.com/facebook/pyrefly/issues/1667
