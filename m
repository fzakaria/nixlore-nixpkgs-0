From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:39:54 +0000
Message-ID: <581925.rc4528339394@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528339394
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    license = lib.licenses.mkLicense {
> +      shortName = "trios-community-1.0";
> +      fullName = "TriOS Community License v1.0";
> +      url = "https://github.com/wispborne/TriOS/blob/${version}/LICENSE.txt";
> +      # Apache-2.0 plus extra conditions on "Extensive Use" (derivatives must
> +      # stay open and may not charge fees), so it is not DFSG-free.
> +      free = false;
> +      redistributable = true;

Is this redistributable? Some assets are not redistributable, according to previous comments and the PR description. Thus, it is not redistributable, and Hydra cannot build it or provide built artefacts. That means that this is false, no?
