From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 22:36:53 +0000
Message-ID: <331833.rc2134844197@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.3a47cdbd0f3d@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.3a47cdbd0f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134844197
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jetpytools/default.nix b/pkgs/development/python-modules/jetpytools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "RgTools and related functions";
> +    homepage = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-pyplugin";

```suggestion
    homepage = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-pyplugin";
    changelog = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-pyplugin/releases";
```
