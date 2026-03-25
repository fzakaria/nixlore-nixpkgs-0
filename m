From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Wed, 25 Mar 2026 13:23:50 +0000
Message-ID: <501897.rc2988202945@nixpkgs.nixlore.dev>
In-Reply-To: <501897.rc2971059791@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.rc2971059791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r2988202945
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "2.1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    pname = "slixmpp_omemo";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-YCtWZzQi7Zz7tit3tVOiVcsBS210/019N9vW2/m6WVk=";
> +  };

> Is github now the preferred source?

Yes. According to [the documentation](https://github.com/NixOS/nixpkgs/blob/32366eda214527d7d49b763542cf3b834542cdc8/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines):

> It's generally preferable to fetch src directly from the repo and not from PyPI. Use fetchPypi when there's a clear technical reason to do so.
