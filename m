From: "TomerAberbach" <TomerAberbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palantir-java-format: init at 2.91.0
Date: Tue, 09 Jun 2026 18:11:58 +0000
Message-ID: <496426.rc3382865846@nixpkgs.nixlore.dev>
In-Reply-To: <496426.rc3372588016@nixpkgs.nixlore.dev>
References: <496426@nixpkgs.nixlore.dev> <496426.rc3372588016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496426#discussion_r3382865846
X-GitHub-Login: TomerAberbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palantir-java-format/package.nix b/pkgs/by-name/pa/palantir-java-format/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  coursier,
> +  makeWrapper,
> +  setJavaClassPath,
> +}:
> +
> +let
> +  pname = "palantir-java-format";
> +  version = "2.89.0";

Diff here btw: https://github.com/NixOS/nixpkgs/compare/074a19fcb9b1bdf15c43e1239515bcf0177c701e..3c182450e6bd6a3fdbfc4d76d876f6bc87d32cbf
