From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.javaProperties: fix cross-compilation
Date: Sat, 06 Dec 2025 16:55:58 +0000
Message-ID: <468123.c3620694790@nixpkgs.nixlore.dev>
In-Reply-To: <468123@nixpkgs.nixlore.dev>
References: <468123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468123#issuecomment-3620694790
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `with` is a bit risky. If for whatever reason the file gets a `jq` in its top function scope, it silently overrides the `with`.
> 
> Your solution with `callPackage` is more explicit, so I prefer that.

Updated!
