From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Tue, 16 Sep 2025 16:26:41 +0000
Message-ID: <441043.rc2353046306@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#discussion_r2353046306
X-GitHub-Login: Midar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -3,20 +3,22 @@
>    autogen,
>    automake,
>    clangStdenv,
> -  fetchfossil,
> +  fetchFromGitea,

Nit: Technically that is incorrect. Forgejo is a fork of Gitea, but it is a hard fork by now no longer maintaining compatibility.
