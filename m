From: "TomerAberbach" <TomerAberbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palantir-java-format: init at 2.91.0
Date: Tue, 09 Jun 2026 18:11:32 +0000
Message-ID: <496426.rc3382863355@nixpkgs.nixlore.dev>
In-Reply-To: <496426.rc3372588016@nixpkgs.nixlore.dev>
References: <496426@nixpkgs.nixlore.dev> <496426.rc3372588016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496426#discussion_r3382863355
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

Done!
