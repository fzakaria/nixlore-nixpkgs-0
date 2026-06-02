From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: use finalAttrs for doInstallCheck config
Date: Tue, 02 Jun 2026 15:58:53 +0000
Message-ID: <526006.c4604240367@nixpkgs.nixlore.dev>
In-Reply-To: <526006@nixpkgs.nixlore.dev>
References: <526006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526006#issuecomment-4604240367
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i vote to remove the `doInstallCheck` callPackage argument and inline it now that `git.overrideAttrs { doInstallCheck = false; }` does the same thing in a more standard way. that could be a different patch though.

https://github.com/NixOS/nixpkgs-vet/issues/205#issuecomment-4509655350

My read from the comment above: we're going the other way. More arguments in the package arguments, less use of `overrideAttrs`.
