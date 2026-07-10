From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isso: add secret file option
Date: Fri, 10 Jul 2026 21:58:46 +0000
Message-ID: <538141.rc3562214429@nixpkgs.nixlore.dev>
In-Reply-To: <538141.patch.aa15810a3974@nixpkgs.nixlore.dev>
References: <538141@nixpkgs.nixlore.dev> <538141.patch.aa15810a3974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538141#discussion_r3562214429
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -37,6 +37,8 @@ in
> 
>            See [Isso Server Configuration](https://posativ.org/isso/docs/configuration/server/)
>            for supported values.
> +          You can set secrets using the secretFile option with environment variables following
> +          <https://isso-comments.de/docs/reference/server-config/#environment-variables>.

Change the link to md supported link, with \[text](link) format
