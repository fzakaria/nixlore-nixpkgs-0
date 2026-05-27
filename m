From: "r3lphi" <r3lphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init of AnkiPA addon for Anki as nixpkg + added self as maintainer.
Date: Wed, 27 May 2026 19:34:41 +0000
Message-ID: <510985.rc3313374792@nixpkgs.nixlore.dev>
In-Reply-To: <510985.rc3105022843@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev> <510985.rc3105022843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985#discussion_r3313374792
X-GitHub-Login: r3lphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/ankipa/default.nix b/pkgs/by-name/an/anki/addons/ankipa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-fLIqLlJtX7e3Yx1gZizjAOteaIPnlthfrCjv8qn7jy8=";
> +  };
> +  patches = [ ./remove-new-languages-check.patch ];
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = ''
> +      Lets you record your own pronounciation of a word or phrase and get it rated by Azure Pronounciation Assessment.
> +    '';

hi, been a minute (two months lol). thank you for your comments. I'm pretty new to open-source contributing so I just want to verify the correct practice here before I do anything. Should I commit all the suggestions here with some temp names and then just squash them into the new package commit?
