From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Fri, 25 Jul 2025 03:24:06 +0000
Message-ID: <425819.rc2230055640@nixpkgs.nixlore.dev>
In-Reply-To: <425819.rc2230020853@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.rc2230020853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2230055640
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +  dontWrapGApps = true;
> +
> +  # needs to be declared twice annoyingly
> +  ORT_STRATEGY = "system";
> +  postInstall = ''
> +    # Wrap binary with environment variables to let onyx load
> +      wrapProgram $out/bin/rapidraw \

got it!
