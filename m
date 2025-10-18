From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 08:40:53 +0000
Message-ID: <452963.rc2441835445@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2441474156@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2441474156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2441835445
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -15,82 +15,88 @@
> [...]
>  
>    # SDR++ uses a rolling release model.
>    # Choose a git hash from head and use the date from that commit as
>    # version qualifier
> -  git_hash = "27ab5bf3c194169ddf60ca312723fce96149cc8e";
> -  git_date = "2024-01-22";
> -  version = "1.1.0-unstable-" + git_date;
> +  version = "unstable-2025-10-06";

Thanks, I had this PR pending for a while and missed the very last commit. I'll change it. Please note that the last commit is just ["testing things"](https://github.com/AlexandreRouma/SDRPlusPlus/commit/4658a1ade6707dee6f2ae09ba9eb71097223ea93).
