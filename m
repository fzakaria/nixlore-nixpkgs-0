From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sun, 15 Sep 2024 16:28:54 +0000
Message-ID: <341215.rc1760119344@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1755183581@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1755183581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1760119344
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qubes-core-qrexec/default.nix b/pkgs/development/python-modules/qubes-core-qrexec/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pyinotify
> +    pygobject3
> +    gtk3
> +  ];
> +
> +  # Should also be packaged as vm-only?

I think current approach with passthru is okayish, as those packages are tightly bound.
Proper splitting will require a qubes package set, which I want to avoid.
