From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 19:17:19 +0000
Message-ID: <489208.c3886439419@nixpkgs.nixlore.dev>
In-Reply-To: <489208@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#issuecomment-3886439419
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, try this:
> 
> ```python
> run_wrapper(
>     ["ls", "-l"],
>     stdout=sys.stderr,
>     stderr=sys.stderr,
> )
> ```

This works. `stderr=sys.stderr` is unnecessary though (tested).
