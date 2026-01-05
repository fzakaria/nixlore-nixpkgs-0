From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/speechd: fails to start with no config file found
Date: Mon, 05 Jan 2026 17:40:17 +0000
Message-ID: <477219.c3711432326@nixpkgs.nixlore.dev>
In-Reply-To: <477219@nixpkgs.nixlore.dev>
References: <477219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477219#issuecomment-3711432326
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this problem. If `services.speechd.config` is not set, `/etc/speech-dispatcher/speechd.conf` should links to `"${cfg.package}/etc/speech-dispatcher"`. It works correctly for me. What's in your `/etc/speech-dispatcher`?
