From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: use finalAttrs for doInstallCheck config
Date: Mon, 01 Jun 2026 19:57:20 +0000
Message-ID: <526006.c4595999474@nixpkgs.nixlore.dev>
In-Reply-To: <526006@nixpkgs.nixlore.dev>
References: <526006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526006#issuecomment-4595999474
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i vote to remove the `doInstallCheck` callPackage argument and inline it now that `git.overrideAttrs { doInstallCheck = false; }` does the same thing in a more standard way. that could be a different patch though.
