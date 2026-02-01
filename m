From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Sun, 01 Feb 2026 03:46:19 +0000
Message-ID: <433695.rc2750486318@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2750486318
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,54 @@
> [...]
> +
> +  But the ability to understand this highly visible implementation without the
> +  need for Nix expertise was determined to be important. Also, any
> +  implementation in which the output data structure is not a hard-coded literal
> +  would unfortunately mean that in order for some attributes to evaluate, some
> +  files that are in essence unnecessary for that evaluation would be nonetheless
> +  evaluated to some extent—a performance penalty that is deemed highly
> +  undesirable considering the pervasive use of this interface.

We should try to follow the [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) guidance in documentation. This not only highlights unreasonably long sentences, it also makes the diff easier to review and comment on.
