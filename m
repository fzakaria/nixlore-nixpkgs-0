From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: add more mirrors
Date: Thu, 12 Nov 2026 12:46:35 +0000
Message-ID: <587166.c6823999009@nixpkgs.nixlore.dev>
In-Reply-To: <587166@nixpkgs.nixlore.dev>
References: <587166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587166#issuecomment-6823999009
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm aware the nix fetchers don't even verify the website's TLS certificate (the specifically pass the `--insecure` option to curl), so there is no additional security risk.
