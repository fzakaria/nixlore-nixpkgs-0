From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/configuration: document NIXPKGS_CONFIG lookup order
Date: Sat, 09 May 2026 13:16:38 +0000
Message-ID: <515272.rc3213194370@nixpkgs.nixlore.dev>
In-Reply-To: <515272.patch.39f064f0e367@nixpkgs.nixlore.dev>
References: <515272@nixpkgs.nixlore.dev> <515272.patch.39f064f0e367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515272#discussion_r3213194370
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -31,6 +31,22 @@ Unfree software is not tested or built in Nixpkgs continuous integration, and th
>  Most unfree licenses prohibit either executing or distributing the software.
>  :::
>  
> +Set `NIXPKGS_CONFIG` to override the configuration file location.

Nit: Use *descriptive present tense* not imperative.

> The NIXPKGS_CONFIG environment variable can override the configuration file location

The surrounding prose uses that, and our doc-guides demand for present tense.
