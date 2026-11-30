From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Mon, 30 Nov 2026 19:32:45 +0000
Message-ID: <595419.c7289567556@nixpkgs.nixlore.dev>
In-Reply-To: <595419@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#issuecomment-7289567556
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would the automatic update script still work with this setup, though?

Yes, it should update `copyparty` which will then automatically also update `u2c`, without needing a dedicated update script.
