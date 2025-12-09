From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noTunes: init at 3.5
Date: Tue, 09 Dec 2025 00:28:37 +0000
Message-ID: <469095.rc2600620388@nixpkgs.nixlore.dev>
In-Reply-To: <469095.r3554705630@nixpkgs.nixlore.dev>
References: <469095@nixpkgs.nixlore.dev> <469095.r3554705630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469095#discussion_r2600620388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notunes/package.nix b/pkgs/by-name/no/notunes/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple macOS application that will prevent iTunes or Apple Music from launching.";

```suggestion
    description = "Simple macOS application that will prevent iTunes or Apple Music from launching.";
```
