From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.phpstan: Failing without composer environment
Date: Mon, 19 Jan 2026 20:48:06 +0000
Message-ID: <474098.c3770078105@nixpkgs.nixlore.dev>
In-Reply-To: <474098@nixpkgs.nixlore.dev>
References: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098#issuecomment-3770078105
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing 2.1.34 ... and the issue is still there. 

I guess the only way to fix this is to switch to PHAR distribution.

See https://github.com/NixOS/nixpkgs/pull/481752
