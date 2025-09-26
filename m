From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Fri, 26 Sep 2025 05:36:19 +0000
Message-ID: <445298.c3336844447@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3336844447
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm i am reopening this issue since the derivation does not seem to be reproducible. I am no longer trying to use Pluto; simply a flake with `julia.withPackages ["Plots"]`. But I get

```
julia> using Plots
ERROR: InitError: could not load library "/nix/store/k5mrawr3pny80hsaq9cih75rkr32z7ii-Qt6Base/lib/libQt6Gui.so"
/nix/store/k5mrawr3pny80hsaq9cih75rkr32z7ii-Qt6Base/lib/libQt6Gui.so: undefined symbol: _ZN9QtPrivate17lcNativeInterfaceEv, version Qt_6
```

I have made sure that julia depot does not exist in home directory.
