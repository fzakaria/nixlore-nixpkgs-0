From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/speechd: fails to start with no config file found
Date: Mon, 05 Jan 2026 18:07:19 +0000
Message-ID: <477219.c3711549006@nixpkgs.nixlore.dev>
In-Reply-To: <477219@nixpkgs.nixlore.dev>
References: <477219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477219#issuecomment-3711549006
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/speech-dispatcher` should link to `"${cfg.package}/etc/speech-dispatcher"` when there is no config. But it doesn't work for you somehow? I can't reproduce this problem so I'm not sure how to debug it.
