From: "CodeCorrupt" <CodeCorrupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chainctl: init at 0.2.416
Date: Fri, 27 Nov 2026 22:32:38 +0000
Message-ID: <519985.rc4724128375@nixpkgs.nixlore.dev>
In-Reply-To: <519985.rc4143256276@nixpkgs.nixlore.dev>
References: <519985@nixpkgs.nixlore.dev> <519985.rc4143256276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519985#discussion_r4724128375
X-GitHub-Login: CodeCorrupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chainctl/package.nix b/pkgs/by-name/ch/chainctl/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Command-line interface for the Chainguard platform";
> +    homepage = "https://edu.chainguard.dev/chainguard/chainctl/";
> +    downloadPage = "https://dl.enforce.dev/chainctl/";

Thanks for calling this out. I've updated the url to point to the download list page.
