From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apple-sdk_26: init at 26.0
Date: Thu, 23 Oct 2025 16:47:33 +0000
Message-ID: <454747.rc2456018006@nixpkgs.nixlore.dev>
In-Reply-To: <454747.patch.23c079624b7c@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev> <454747.patch.23c079624b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747#discussion_r2456018006
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json b/pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json
> @@ -888,5 +888,183 @@
>        "hash": "sha256-o4tCuCAIgAYg/Li3wTs12mVWr5C/4vbwu1zi+kJ9d6w=",
>        "version": "11417.121.6"
>      }
> +  },
> +  "26.0": {

I think these should be squashed into the commit adding the SDK, as otherwise the intermediate state is sorta weird (the source release function will `throw`). Though if we want to support adding SDKs before their source releases are out, that might be fine (and possibly we should decouple the two more in general anyway).
