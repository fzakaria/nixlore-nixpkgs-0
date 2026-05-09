From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp: upstream and nixpkgs repo inconsistencies
Date: Sat, 09 May 2026 14:36:33 +0000
Message-ID: <518404.c4412764221@nixpkgs.nixlore.dev>
In-Reply-To: <518404@nixpkgs.nixlore.dev>
References: <518404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518404#issuecomment-4412764221
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for starting this discussion and maintaining the upstream flake.

A flake is not an option, but I would consider aligning the nixpkgs derivation with upstream to simplify synchronisation of useful changes. (I haven't looked at the flake, so it's a general statement about the direction, not specific changes.)

For example, I adopted a bunch of changes from the upstream flake of `gpclient` recently. 

As a side note, even if our derivation were to be a verbatim copy of the upstream one, I'd still expect our maintainers to validate the quality of the package in nixpkgs context, which may be different from the upstream one.
