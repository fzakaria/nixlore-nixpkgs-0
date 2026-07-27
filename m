From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Mon, 27 Jul 2026 22:52:29 +0000
Message-ID: <544077.c5097681811@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-5097681811
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux-only is fine.  If a Mac user wants support down the road, they're welcome to add it.  If you do restrict to Linux-only, please remove the `stdenv.hostPlatform.isLinux` checks.
