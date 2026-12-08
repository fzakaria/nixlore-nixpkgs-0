From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grav: make the pre-start script run privileged
Date: Tue, 08 Dec 2026 20:01:10 +0000
Message-ID: <598860.c7529499500@nixpkgs.nixlore.dev>
In-Reply-To: <598860@nixpkgs.nixlore.dev>
References: <598860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598860#issuecomment-7529499500
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Command%20lines one of these "Special executable prefixes" to only relax the sandbox for pre start?
