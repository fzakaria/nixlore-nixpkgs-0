From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Tue, 27 Jan 2026 20:38:26 +0000
Message-ID: <470088.rc2733739496@nixpkgs.nixlore.dev>
In-Reply-To: <470088.rc2733486608@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev> <470088.rc2733486608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#discussion_r2733739496
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchitchio/default.nix b/pkgs/build-support/fetchitchio/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      gameUrl ? null,
> +      extraMessage ? null,
> +      ...
> +    }:
> +    {
> +      url =
> +        if apiKey == "" then
> +          throw "Either set NIXPKGS_ITCHIO_API_KEY or manually download ${

Doing nothing is fine. It is not a regression because `requireFile` also does nothing.
