From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: noto-fonts-subset (affecting libreoffice)
Date: Sun, 01 Mar 2026 15:38:13 +0000
Message-ID: <495219.c3980310047@nixpkgs.nixlore.dev>
In-Reply-To: <495219@nixpkgs.nixlore.dev>
References: <495219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495219#issuecomment-3980310047
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the issue isn't in the stirling-pdf package itself. The stirling-pdf module creates a systemd unit that depends on libreoffice, so the libreoffice build failure is propegating to the stirling-pdf module.
