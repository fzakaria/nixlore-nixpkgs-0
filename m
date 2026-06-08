From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-remotecontrollers: init at 0-unstable-2026-06-06
Date: Mon, 08 Jun 2026 14:26:54 +0000
Message-ID: <520003.rc3373982009@nixpkgs.nixlore.dev>
In-Reply-To: <520003.rc3371216957@nixpkgs.nixlore.dev>
References: <520003@nixpkgs.nixlore.dev> <520003.rc3371216957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520003#discussion_r3373982009
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-remotecontrollers/default.nix b/pkgs/kde/plasma/plasma-remotecontrollers/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # unreleased package against a stable Plasma release.
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'set(PROJECT_VERSION "6.4.50")' 'set(PROJECT_VERSION "${plasma-workspace.version}")'
> +  '';
> +
> +  meta = {
> +    license = with lib.licenses; [
> +      bsd2

Could you link to said patch?
