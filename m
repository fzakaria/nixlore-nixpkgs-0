From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Mon, 12 Oct 2026 21:20:50 +0000
Message-ID: <572622.c6132821569@nixpkgs.nixlore.dev>
In-Reply-To: <572622@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#issuecomment-6132821569
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good catch on including the ofl licence, but upstream does also have Apache 2 and MIT.
> 
> So I believe it should be
> 
> ```nix
> license =
>       with lib.licenses;
>       AND [
>         (OR [
>           mit
>           asl20
>         ])
>         ofl
>       ];
> ```

I saw it but we don't use the rust part of the repo so we take only font licence? (not sure about that, can you confirm)
