From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-admin-gtk4: init at 1.2.0
Date: Wed, 22 Apr 2026 22:05:46 +0000
Message-ID: <489094.rc3127158598@nixpkgs.nixlore.dev>
In-Reply-To: <489094.rc2869786757@nixpkgs.nixlore.dev>
References: <489094@nixpkgs.nixlore.dev> <489094.rc2869786757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489094#discussion_r3127158598
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Extension for Nautilus to do administrative operations";
> +    homepage = "https://github.com/MacTavishAO/nautilus-admin-gtk4";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

please add a single commit by adding yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

with a commit message like: `maintainers: add verantor`

then have a commit containing this package.

```suggestion
    maintainers = with lib.maintainers; [ verantor ];
```

this just ensures, that for future updates you can approve the updates and do not need our help.
