From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: allow substitutes
Date: Mon, 03 Nov 2025 01:43:47 +0000
Message-ID: <457960.c3478660141@nixpkgs.nixlore.dev>
In-Reply-To: <457960@nixpkgs.nixlore.dev>
References: <457960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457960#issuecomment-3478660141
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`always-allow-substitutes`](https://nix.dev/manual/nix/2.26/command-ref/conf-file#conf-always-allow-substitutes) in nix.conf is another workaround. However this undoes the effect of all the derivations that set `allowSubstitutes = false` for performance reasons.
