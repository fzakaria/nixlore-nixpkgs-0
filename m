From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Sat, 15 Nov 2025 01:51:31 +0000
Message-ID: <461728.c3535365258@nixpkgs.nixlore.dev>
In-Reply-To: <461728@nixpkgs.nixlore.dev>
References: <461728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461728#issuecomment-3535365258
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that. Turns out pkg-config is only needed when systemd flag is on.
