From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mailbox: init at 4.10.1
Date: Wed, 18 Mar 2026 15:55:30 +0000
Message-ID: <501014.rc2954488085@nixpkgs.nixlore.dev>
In-Reply-To: <501014.patch.ea44abfe24c0@nixpkgs.nixlore.dev>
References: <501014@nixpkgs.nixlore.dev> <501014.patch.ea44abfe24c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501014#discussion_r2954488085
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mailbox/default.nix b/pkgs/development/python-modules/django-mailbox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytest-django
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Import mail from POP3, IMAP, local email mailboxes or directly from Postfix or Exim4 into your Django application automatically";
> +    homepage = "https://github.com/coddingtonbear/django-mailbox";
> +    changelog = "https://github.com/coddingtonbear/django-mailbox/blob/${finalAttrs.src.tag}/CHANGELOG.md";

404

```suggestion
    changelog = "https://github.com/coddingtonbear/django-mailbox/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
```
