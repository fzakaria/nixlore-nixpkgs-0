From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: fix cross
Date: Mon, 17 Nov 2025 17:26:16 +0000
Message-ID: <462500.c3543056915@nixpkgs.nixlore.dev>
In-Reply-To: <462500@nixpkgs.nixlore.dev>
References: <462500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462500#issuecomment-3543056915
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation on darwin failed because of a transitive failure, `gnugrep`.
