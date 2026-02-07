From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rog-control-center: no tray icon
Date: Sat, 07 Feb 2026 09:56:49 +0000
Message-ID: <455932.c3864065050@nixpkgs.nixlore.dev>
In-Reply-To: <455932@nixpkgs.nixlore.dev>
References: <455932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455932#issuecomment-3864065050
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very likely your shell is configured weird, and the autostart stuff runs before the shell is ready. That's a shell problem, not a rogcc problem.
