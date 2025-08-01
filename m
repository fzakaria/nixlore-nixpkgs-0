From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: patch paths
Date: Fri, 01 Aug 2025 07:35:03 +0000
Message-ID: <429776.c3143495303@nixpkgs.nixlore.dev>
In-Reply-To: <429776@nixpkgs.nixlore.dev>
References: <429776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429776#issuecomment-3143495303
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This has been frowned upon in the past, as it might fail
> 
> plain `--replace` is now deprecated, and `--replace-fail` is enforced instead
> 
> > or not get the correct places
> 
> just add more context from around, like `--replace-fail '"ifconfig"' '"${lib.getExe' net-tools "ifconfig"}"'`

Should be fixed in the latest push. This is what I ran locally :) It shouldn't replace places that aren't needed.
