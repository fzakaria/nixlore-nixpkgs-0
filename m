From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lix: cannot use overlay with lixPackageSets.git.lix
Date: Fri, 14 Nov 2025 15:53:18 +0000
Message-ID: <461447.c3533406736@nixpkgs.nixlore.dev>
In-Reply-To: <461447@nixpkgs.nixlore.dev>
References: <461447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461447#issuecomment-3533406736
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected due to the way the package set is constructed.

The documentation really shouldn't be showing that tbh.. I wonder if that snippet works when you're using Lix from their flake.

Try something like this: https://github.com/NixOS/nixpkgs/pull/445223#issuecomment-3330902652
