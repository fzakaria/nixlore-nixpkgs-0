From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 23 Apr 2026 17:00:12 +0000
Message-ID: <511131.rc3132420136@nixpkgs.nixlore.dev>
In-Reply-To: <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev> <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#discussion_r3132420136
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave-origin/make-brave.nix b/pkgs/by-name/br/brave-origin/make-brave.nix
> @@ -0,0 +1,314 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    homepage = "https://brave.com/";
> +    description = "Privacy-oriented browser for Desktop and Laptop computers";
> +    changelog =
> +      "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#"

The Origin version changelog file is `https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP_ORIGIN.md` (currently empty..)
