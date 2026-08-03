From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pychromedevtools: init at 1.0.4
Date: Mon, 03 Aug 2026 19:12:46 +0000
Message-ID: <548116.c5170660362@nixpkgs.nixlore.dev>
In-Reply-To: <548116@nixpkgs.nixlore.dev>
References: <548116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548116#issuecomment-5170660362
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately this was not needed for Anki 26.08. After an update to uv, the Anki package complained about this library being missing, but it is only a dev dependency: https://github.com/NixOS/nixpkgs/pull/545869

If you need this library for something else, feel free to cherry pick it.
