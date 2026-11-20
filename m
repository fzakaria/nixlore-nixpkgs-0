From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 13:17:26 +0000
Message-ID: <583190.rc4642886762@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4642886762
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +        withGlxContext
> +        withObjImporter
> +        withSdl2Application
> +        withVulkan
> +        withWindowlessGlxApplication
> +        # keep-sorted end
> +        ;
> +    };

```suggestion
  passthru = {
    inherit
      # keep-sorted start case=no numeric=no block=yes
      withAnyImageImporter
      withAnySceneImporter
      withAudio
      withGlfwApplication
      withGlxApplication
      withGlxContext
      withObjImporter
      withSdl2Application
      withVulkan
      withWindowlessGlxApplication
      # keep-sorted end
      ;
```

I don't see the point of `args` here. Did you find that in other places ?
