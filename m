From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Tue, 04 Aug 2026 08:16:40 +0000
Message-ID: <548530.c5176372418@nixpkgs.nixlore.dev>
In-Reply-To: <548530@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#issuecomment-5176372418
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How have you tested this package? Since it doesn't have a binary to run

Added an automated smoke test running `dispatcharr-manage --version`, I plan to follow up this PR with an actual Nixos module to run it as a service after the package is there.
