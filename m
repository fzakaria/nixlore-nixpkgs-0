From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cubiclauncher: init at 36.0.0
Date: Fri, 16 Oct 2026 15:11:53 +0000
Message-ID: <574690.rc4296155655@nixpkgs.nixlore.dev>
In-Reply-To: <574690.patch.533f3af82fff@nixpkgs.nixlore.dev>
References: <574690@nixpkgs.nixlore.dev> <574690.patch.533f3af82fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574690#discussion_r4296155655
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28023,6 +28028,11 @@
>      githubId = 7512804;
>      name = "Martin Langlotz";
>    };
> +  staFF6773 = {
> +    github = "staFF6773";
> +    githubId = 108166164;
> +    name = "Notstaff";
> +  };

It looks like this is the upstream maintainer, but the `meta.maintainers` attribute is about the designated maintainer *within Nixpkgs*, and it's fine (and extremely common) for the Nixpkgs maintainer to not be an upstream maintainer.
