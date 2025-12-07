From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: fetch tags reproducibly and allow unstable version package to use `git describe`
Date: Sun, 07 Dec 2025 23:16:56 +0000
Message-ID: <466743.c3623736809@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743#issuecomment-3623736809
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about sub-modules?  
From example I see that it is inferred easily from version of package. But sub-modules may have own version and not always listed in derivation explicitly.

When considering interface for tags in sub-modules, worth to think about how they are going to be updated since I was not able to find update scripts that do something for sub-modules.

Asking because faced this problem in https://github.com/NixOS/nixpkgs/pull/461391 where root package vends bundled in sub-module having own version.
