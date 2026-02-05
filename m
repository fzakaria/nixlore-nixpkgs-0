From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altair: add darwin support
Date: Thu, 05 Feb 2026 00:11:57 +0000
Message-ID: <436155.rc2766494564@nixpkgs.nixlore.dev>
In-Reply-To: <436155.rc2766412793@nixpkgs.nixlore.dev>
References: <436155@nixpkgs.nixlore.dev> <436155.rc2766412793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436155#discussion_r2766494564
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
> @@ -1,42 +1,94 @@
> [...]
> +      kashw2
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };
> +
> +  appimageContents = appimageTools.extract {
> +    inherit pname version;
> +    src = sources.x86_64-linux;

I've resolved this with a throwSystem call
