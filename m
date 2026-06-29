From: "lunw1024" <lunw1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: black screen/no output when started from display manager
Date: Mon, 29 Jun 2026 03:58:56 +0000
Message-ID: <518280.c4828859053@nixpkgs.nixlore.dev>
In-Reply-To: <518280@nixpkgs.nixlore.dev>
References: <518280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518280#issuecomment-4828859053
X-GitHub-Login: lunw1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my case the issue was installing Niri 25.11 instead of 26.04

This worked for me as well. Check if you have a stale `~/.config/systemd/user/niri.service`!
