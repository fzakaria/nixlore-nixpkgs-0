From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisette: init at 0.1.2
Date: Sun, 05 Apr 2026 09:13:00 +0000
Message-ID: <506358.rc3036625287@nixpkgs.nixlore.dev>
In-Reply-To: <506358.rc3035387894@nixpkgs.nixlore.dev>
References: <506358@nixpkgs.nixlore.dev> <506358.rc3035387894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506358#discussion_r3036625287
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lisette/package.nix b/pkgs/by-name/li/lisette/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cargoHash = "sha256-E+8eFfftyrIGNfddQqDmmfPpv1FyYg2u00+KKru+B0Y=";
> +
> +  preCheck = ''
> +    export NO_COLOR=true
> +  '';
> +
> +  nativeCheckInputs = [
> +    go

Lisette 0.1.3 is about to be released, let's see if you get feedback on this. I'll do the changes accordingly in that case.
