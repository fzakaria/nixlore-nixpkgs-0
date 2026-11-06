From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Fri, 06 Nov 2026 20:03:05 +0000
Message-ID: <511890.rc4497003665@nixpkgs.nixlore.dev>
In-Reply-To: <511890.rc4492472255@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.rc4492472255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r4497003665
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -123,12 +131,19 @@ let
>        version = "v8.3.3.23+5";

We already discussed this: it's needed the first time you open a document after upgrading (and if a file has not been opened in years then very old versions are still needed, because stuff is encrypted this cannot be done in the background, someone has to open it in the browser manually)

If someone has time, what we should/could do is split this in individual packages, and base the install of these on a setting at the service level (which could default to an appropriate value based on system.stateVersion), but I'm not sure how easy it would be with regard to the directory structure cryptpad expects.
(And this mess already takes me more time than I have to keep up, so I'm sorry but I'll pass...)
