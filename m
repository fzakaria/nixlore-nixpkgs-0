From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 15:09:12 +0000
Message-ID: <567803.rc4123791547@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4123791547
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,561 +1,45 @@
> [...]
> -```ShellSession
> -$ cd /path/to/nixpkgs/doc
> -$ nix-shell
> -```
> +Consider using the tooling in the documentation development environment.
> 
> -To load the documentation development environment automatically when entering that directory:
> +Within `/path/to/nixpkgs/doc`, run `nix-shell`.

I'm not sure why that needed changing, because now you've replaced a highly structured guideline with an unstructured one.

I'd be fine with a change of the introductory sentence, because maybe "to avoid repetition" is a useless qualifier here.
