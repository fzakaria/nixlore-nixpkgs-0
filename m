From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 10:18:12 +0000
Message-ID: <432482.rc2265216400@nixpkgs.nixlore.dev>
In-Reply-To: <432482.patch.f932fa8272be@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev> <432482.patch.f932fa8272be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#discussion_r2265216400
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28146,6 +28146,12 @@
> [...]
>      name = "Zach Coyle";
>    };
> +  ZachDavies = {
> +    name = "Zach Davies";
> +    email = "zdmalta@proton.me";
> +    github = "ZachDavies";
> +    githubId = 131615861;
> +  }

```suggestion
  };
```

Missing a semicolon here
