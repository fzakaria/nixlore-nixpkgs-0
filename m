From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: `nova_core` can cause boot loop
Date: Mon, 22 Dec 2025 21:32:21 +0000
Message-ID: <473350.c3684253286@nixpkgs.nixlore.dev>
In-Reply-To: <473350@nixpkgs.nixlore.dev>
References: <473350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473350#issuecomment-3684253286
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix you can try adding  `boot.blacklistedKernelModules = ["nouveau" "nova_core"];` edit: I just noticed you had already put a solution.
