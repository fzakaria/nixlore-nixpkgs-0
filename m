From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisette: init at 0.1.2
Date: Sat, 04 Apr 2026 09:29:01 +0000
Message-ID: <506358.rc3035387894@nixpkgs.nixlore.dev>
In-Reply-To: <506358.patch.e308dc72ca78@nixpkgs.nixlore.dev>
References: <506358@nixpkgs.nixlore.dev> <506358.patch.e308dc72ca78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506358#discussion_r3035387894
X-GitHub-Login: phanirithvij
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

Our go latest version is 1.26.1 but in the repo, there is a file `go-version` with go pinned to 1.25.5.

I am not sure whether it supports 1.26.1, but the tests pass so I guess that it is supported. Still opened this question https://github.com/ivov/lisette/discussions/5 upstream.
