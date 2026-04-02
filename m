From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] livekit-cli: 1.5.1 -> 2.16.0; modernize
Date: Thu, 02 Apr 2026 17:02:57 +0000
Message-ID: <506053.rc3029241698@nixpkgs.nixlore.dev>
In-Reply-To: <506053.patch.be3bce45f4de@nixpkgs.nixlore.dev>
References: <506053@nixpkgs.nixlore.dev> <506053.patch.be3bce45f4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506053#discussion_r3029241698
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4438,6 +4438,11 @@
>      github = "carlthome";
>      githubId = 1595907;
>    };
> +  carschandler = {
> +    name = "Cars Chandler";
> +    github = "carschandler";
> +    githubId = 92899389;
> +  };

When adding yourself to `maintainer-list.nix`, you should make a separate commit, as mentioned [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
