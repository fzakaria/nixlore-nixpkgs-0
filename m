From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: fix system libs
Date: Tue, 24 Nov 2026 12:05:25 +0000
Message-ID: <578848.c7130949177@nixpkgs.nixlore.dev>
In-Reply-To: <578848@nixpkgs.nixlore.dev>
References: <578848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578848#issuecomment-7130949177
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening for the remaining Zstd fix: SQLite already resolves correctly, but zstd still resolves to the Python binding rather than pkgs.zstd.
