From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mailmerge: init at 2.3.0
Date: Thu, 12 Nov 2026 19:47:55 +0000
Message-ID: <584653.rc4555514569@nixpkgs.nixlore.dev>
In-Reply-To: <584653.patch.44b795560360@nixpkgs.nixlore.dev>
References: <584653@nixpkgs.nixlore.dev> <584653.patch.44b795560360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584653#discussion_r4555514569
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailmerge/default.nix b/pkgs/development/python-modules/mailmerge/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    click
> +    html5lib
> +    jinja2
> +    markdown
> +  ];
> +

any chance you could add the tests? https://github.com/awdeorio/mailmerge/tree/develop/tests likely via `pytestCheckHook` + also adding a `pythonImportsCheckHook` would be great.

Docs: https://github.com/NixOS/nixpkgs/blob/f72ca2fb8c1028e4a54d140e38c07cc2125f52f3/doc/languages-frameworks/python.section.md#setup-hooks-setup-hooks
