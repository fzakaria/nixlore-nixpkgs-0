From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 21:29:56 +0000
Message-ID: <574536.rc4299523520@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299523520
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/command-not-found.pl b/pkgs/by-name/co/command-not-found/command-not-found.pl
> @@ -21,7 +24,7 @@
>      print STDERR "If you are using nix-channels you can run:\n";
>      print STDERR "    sudo nix-channel --update\n";
>      print STDERR "\n";
> -    print STDERR "If you are using flakes, see nix-index and nix-index-database.\n";
> +    print STDERR "If you are using flakes, try using a channel tarball release, which includes the database.\n";

We should probably keep the nix-index suggestion, e.g.:

```suggestion
    print STDERR "If you are using flakes, see nix-index and nix-index-database or try using a channel tarball release, which includes the database.\n";
```

(feel free to wrap if too long)
