From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Sat, 22 Aug 2026 14:48:05 +0000
Message-ID: <461073.rc3836282828@nixpkgs.nixlore.dev>
In-Reply-To: <461073.rc3830613577@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.rc3830613577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3836282828
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installTargets = [
> +    "install-bin"
> +    "install-doc"
> +  ];
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +

Indeed - added `passthru` link to expose the test, and rebased the commits to have just the `init at 0.3.0` and `add module` - no point keeping old 0.2.1 commit around.
