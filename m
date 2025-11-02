From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-25.05] pixi: 0.46.0 -> 0.59.0
Date: Sun, 02 Nov 2025 09:44:33 +0000
Message-ID: <457576.c3477790235@nixpkgs.nixlore.dev>
In-Reply-To: <457576@nixpkgs.nixlore.dev>
References: <457576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457576#issuecomment-3477790235
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that bumping the OpenSSL crate likely isn't needed in terms of security, we're not using their vendored OpenSSL library but the nixpkgs one for pixi.
