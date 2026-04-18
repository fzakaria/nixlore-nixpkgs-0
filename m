From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymystem3: drop
Date: Sat, 18 Apr 2026 22:51:09 +0000
Message-ID: <511029.rc3105960066@nixpkgs.nixlore.dev>
In-Reply-To: <511029.rc3105943886@nixpkgs.nixlore.dev>
References: <511029@nixpkgs.nixlore.dev> <511029.rc3105943886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511029#discussion_r3105960066
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1698,6 +1698,7 @@ mapAliases {
>    purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been renamed to/replaced by 'pidginPackages.purple-xmpp-http-upload'"; # Converted to throw 2025-10-27
>    pyCA = warnAlias "'pyCA' was renamed to 'pyca'" pyca; # Added 2026-02-12
>    pyload-ng = throw "'pyload-ng' has been removed due to vulnerabilities and being unmaintained"; # Added 2026-03-21
> +  pymysystem3 = throw "'pymysystem3' has been removed because it is broken and unmaintained"; # Aded 2026-04-18

in all seriousness, you making a great job at reviewing the pr, you should consider becoming a committer :)
