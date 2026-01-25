From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: 1.4.1 -> 1.5.1
Date: Sun, 25 Jan 2026 18:20:40 +0000
Message-ID: <482827.c3797043848@nixpkgs.nixlore.dev>
In-Reply-To: <482827@nixpkgs.nixlore.dev>
References: <482827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482827#issuecomment-3797043848
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The vscode extension FOD not being reproducible is not really a harper issue, hence i don't consider it a blocker for harper.~~

I've run into issues like this before with go and npm dependencies depending on where in the world i tried to fetch from. This is one reason `proxyVendor` is useful for go packages.
