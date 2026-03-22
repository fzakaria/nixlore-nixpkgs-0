From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Sun, 22 Mar 2026 05:33:16 +0000
Message-ID: <501897.rc2971063575@nixpkgs.nixlore.dev>
In-Reply-To: <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r2971063575
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    twomemo
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A plugin for slixmpp offering the OMEMO Multi-End Message and Object Encryption protocol, based on python-omemo.";

```suggestion
    description = "Slixmpp plugin for the Multi-End Message and Object Encryption protocol";
```
descriptions shouldn't start with articles or have punctuation
