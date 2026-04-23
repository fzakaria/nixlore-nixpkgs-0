From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 23 Apr 2026 17:01:34 +0000
Message-ID: <511131.rc3132426899@nixpkgs.nixlore.dev>
In-Reply-To: <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev> <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#discussion_r3132426899
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave-origin/make-brave.nix b/pkgs/by-name/br/brave-origin/make-brave.nix
> @@ -0,0 +1,314 @@
> [...]
> +    # Bypass upstream wrapper which suppresses errors
> +    $out/opt/brave.com/${packagePath}/brave --version
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    homepage = "https://brave.com/";

might be better to set it to `https://brave.com/origin/download-nightly/`
