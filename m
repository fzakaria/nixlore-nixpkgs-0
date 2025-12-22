From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grammalecte: update src.url
Date: Mon, 22 Dec 2025 18:41:04 +0000
Message-ID: <473326.rc2640862225@nixpkgs.nixlore.dev>
In-Reply-To: <473326.rc2640807445@nixpkgs.nixlore.dev>
References: <473326@nixpkgs.nixlore.dev> <473326.rc2640807445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473326#discussion_r2640862225
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -191,6 +191,7 @@ mapAliases {
>    gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
>    gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
>    gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
> +  grammalecte = throw "'grammalecte' ssl certs expired"; # Added 2025-12-22

Oh, nice find-I guess we can just use that instead! I will update the PR.

I think I am wrong about the html certs. I got the ssl error (which also shows up when there's a a 404). But then when I went to https://grammalecte.net/ and clicked development I got redirected to http://grammalecte.net:8080/, which confused me haha

thank you for looking into this!
