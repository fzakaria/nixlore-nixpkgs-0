From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: by-name for scopes to ease maintainer merging
Date: Fri, 29 Aug 2025 21:21:21 +0000
Message-ID: <432625.c3238305008@nixpkgs.nixlore.dev>
In-Reply-To: <432625@nixpkgs.nixlore.dev>
References: <432625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432625#issuecomment-3238305008
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach currently used in nixpkgs, is to create a sub `pkgs/by-name` structure for the package set itself, like [tclPackages](https://github.com/NixOS/nixpkgs/pull/344716). I dont know if nested `by-name` is possible, and would be beneficial
