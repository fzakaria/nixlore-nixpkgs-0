From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 15:48:36 +0000
Message-ID: <563175.rc4303317979@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303317979
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -42,191 +43,241 @@ let
> [...]
> +        <fontconfig>
> +          <description>Extend the standard config with fonts from the Emacs withPackages wrapper</description>
> +          <dir>${deps}/share/fonts</dir>
> +          <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
> +        </fontconfig>
> +      ''
> +    else
> +      "";

nonblocking:

```suggestion
      "notUsed";
```

a bit more informative?
