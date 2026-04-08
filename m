From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.signalrcore: init at 1.0.2
Date: Wed, 08 Apr 2026 01:12:59 +0000
Message-ID: <507764.rc3048692914@nixpkgs.nixlore.dev>
In-Reply-To: <507764.patch.67c6c471d7dc@nixpkgs.nixlore.dev>
References: <507764@nixpkgs.nixlore.dev> <507764.patch.67c6c471d7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507764#discussion_r3048692914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = {
> +    mainProgram = "signalrcore";
> +
> +    description = "A complete Python client for ASP.NET Core SignalR — supporting all transports, encodings, authentication, and reconnection strategies.";
> +    homepage = "https://mandrewcito.github.io/signalrcore";
> +    changelog = "https://github.com/mandrewcito/signalrcore/releases/tag/${version}";
> +    license = lib.licenses.mit;
> +

```suggestion
    description = "Complete Python client for ASP.NET Core SignalR — supporting all transports, encodings, authentication, and reconnection strategies";
    homepage = "https://mandrewcito.github.io/signalrcore";
    changelog = "https://github.com/mandrewcito/signalrcore/releases/tag/${version}";
    license = lib.licenses.mit;
```
