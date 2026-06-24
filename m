From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Wed, 24 Jun 2026 20:49:45 +0000
Message-ID: <533115.c4793496344@nixpkgs.nixlore.dev>
In-Reply-To: <533115@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#issuecomment-4793496344
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm... Not really sure where all these errors are coming from:
> 
>   * https://github.com/NixOS/nixpkgs/actions/runs/28088227828/job/83159485941?pr=533115#step:7:406
> 
>   * https://github.com/NixOS/nixpkgs/actions/runs/28088227828/job/83159485953?pr=533115#step:7:409
> 
> 
> Is it just CI environment choking on something?

`nix-build` also fails with an infinite recursion error. See https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3470191547.
