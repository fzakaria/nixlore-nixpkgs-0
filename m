From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtune: drop (unmaintained)
Date: Mon, 06 Jul 2026 00:37:40 +0000
Message-ID: <537830.rc3525937471@nixpkgs.nixlore.dev>
In-Reply-To: <537830.patch.58e6eeaaefd1@nixpkgs.nixlore.dev>
References: <537830@nixpkgs.nixlore.dev> <537830.patch.58e6eeaaefd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537830#discussion_r3525937471
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -632,6 +632,7 @@ mapAliases {
>    threadpool = throw "'threadpool' has been removed, since it is obsolete"; # Added 2026-01-09
>    tikzplotlib = throw "tikzplotlib was removed because it is incompatible with recent versions of matplotlib and webcolors"; # added 2025-11-11
>    torchtnt-nightly = throw "'torchtnt-nightly' was only needed as a test dependency for 'torcheval', but these tests are no longer run"; # added 2025-11-12
> +  torchtrune = throw "'torchtune' weas removed because it is unmaintained"; # added 2026-07-02

```suggestion
  torchtune = throw "'torchtune' was removed because it is unmaintained upstream."; # added 2026-07-02
```
