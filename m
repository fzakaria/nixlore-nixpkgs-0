From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 08 Aug 2025 01:50:59 +0000
Message-ID: <431820.c3166321044@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3166321044
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @greg-hellings on this I think. It doesn't matter too much, let's make a decision, but I'd choose to copy MinGW.

1. It more explicitly denotes that Windows requires dynamic libraries to be on the `$PATH`
2. When packaging existing MinGW software, it's very slightly easier to copy that
3. Requires fewer symlinks, and I have problems with symlinks sometimes, but I haven't identified exactly when
