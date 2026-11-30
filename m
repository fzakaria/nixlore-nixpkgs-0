From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.8.2 -> 1.9.0
Date: Mon, 30 Nov 2026 10:47:59 +0000
Message-ID: <595498.rc4738069509@nixpkgs.nixlore.dev>
In-Reply-To: <595498.patch.1ffa20e4a1fa@nixpkgs.nixlore.dev>
References: <595498@nixpkgs.nixlore.dev> <595498.patch.1ffa20e4a1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595498#discussion_r4738069509
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
> @@ -8,9 +8,10 @@
>    rubber,
>    hevea,
>    emacs,
> -  version ? "1.8.2",
> +  version ? "1.9.0",

It might be wise to keep 1.8.2 the default while clients (frama-c, easycrypt, …) have not been updated.
