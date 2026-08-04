From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Tue, 04 Aug 2026 18:26:52 +0000
Message-ID: <548704.c5183030590@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5183030590
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although adding to that: I think if a package can not be easily re-init we should just deprecate (`warnAlias`, `lib.warnOnInstantiate` etc.) it like we already usually do before dropping potentially commonly used packages. That way people get friction but can still use it (and/or complain)
