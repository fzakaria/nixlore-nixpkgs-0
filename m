From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mailmerge: init at 2.3.0
Date: Thu, 12 Nov 2026 19:48:35 +0000
Message-ID: <584653.rc4555521152@nixpkgs.nixlore.dev>
In-Reply-To: <584653.patch.44b795560360@nixpkgs.nixlore.dev>
References: <584653@nixpkgs.nixlore.dev> <584653.patch.44b795560360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584653#discussion_r4555521152
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailmerge/default.nix b/pkgs/development/python-modules/mailmerge/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    click
> +    html5lib
> +    jinja2
> +    markdown
> +  ];
> +
> +  meta = {
> +    description = "A simple, command line mail merge tool.";

```suggestion
    description = "Command line mail merge tool";
```
nixpkgs guidelines dictates that descriptions mustn't start with an article or end with punctuation
