From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: frigate-libavformat-major-version: line 2: grep: command not found
Date: Wed, 11 Mar 2026 20:39:26 +0000
Message-ID: <499019.c4042069471@nixpkgs.nixlore.dev>
In-Reply-To: <499019@nixpkgs.nixlore.dev>
References: <499019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499019#issuecomment-4042069471
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is your `services.frigate.settings.ffmpeg.path` config? Is the problem the assumption that `grep` is always available?

Edit: it is the latter, the log was too wide for me to notice.
