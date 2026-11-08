From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Sun, 08 Nov 2026 03:29:24 +0000
Message-ID: <584791.rc4504869806@nixpkgs.nixlore.dev>
In-Reply-To: <584791.patch.36711343ba8b@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev> <584791.patch.36711343ba8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#discussion_r4504869806
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
> @@ -162,6 +162,9 @@ python3.pkgs.buildPythonApplication {
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "qutebrowser";
>      platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
> +    knownVulnerabilities = [
> +      "Still accepts eMudhra TLS certs."

This probably needs an pointer to upstream
