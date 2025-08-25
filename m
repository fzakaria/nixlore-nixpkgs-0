From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 13:47:17 +0000
Message-ID: <436766.rc2298160824@nixpkgs.nixlore.dev>
In-Reply-To: <436766.r3151549711@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.r3151549711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298160824
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15675,4 +15675,6 @@ with pkgs;
>    davis = callPackage ../by-name/da/davis/package.nix {
>      php = php83; # https://github.com/tchapi/davis/issues/195
>    };
> +
> +  lucide = callPackage ../data/fonts/lucide { };

```suggestion
```
New packages are defined in `pkgs/by-name`. Rename/move the `default.nix` file to `pkgs/by-name/lu/luciole/package.nix` and delete this line.
