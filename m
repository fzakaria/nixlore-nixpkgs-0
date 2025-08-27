From: "p-louis" <p-louis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 27 Aug 2025 08:38:20 +0000
Message-ID: <435169.rc2303275443@nixpkgs.nixlore.dev>
In-Reply-To: <435169.rc2303248663@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.rc2303248663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2303275443
X-GitHub-Login: p-louis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/kotlin-lsp" --set JAVA_HOME ${openjdk} --prefix PATH : ${
> +      lib.strings.makeBinPath [
> +        openjdk
> +        maven

fair point, I'll remove it for the time being
