From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnextcloudapp: allow convenient filtering in allowNonSourcePredicate
Date: Fri, 21 Nov 2025 18:32:03 +0000
Message-ID: <463347.c3564182279@nixpkgs.nixlore.dev>
In-Reply-To: <463347@nixpkgs.nixlore.dev>
References: <463347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463347#issuecomment-3564182279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't you work around this with `parseDrvName`?

I think that doesn't work because of `-v` and then only coming the version.

From the docs:

> The package name is everything up to but not including the first dash not followed by a letter, and the version is everything following that dash.

I am using getName right now as shown in the example snippet how to fix the problem and that already tries to use parseDrvName https://github.com/NixOS/nixpkgs/blob/d792a6e0cd4ba35c90ea787b717d72410f56dc40/lib/strings.nix#L2005-L2009
