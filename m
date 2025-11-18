From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 18 Nov 2025 18:21:31 +0000
Message-ID: <459543.rc2539241843@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2539241843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/package-types.nix b/lib/package-types.nix
> @@ -0,0 +1,12 @@
> [...]
> +  "library"
> +  "container"
> +  "operating-system"
> +  "device-driver"
> +  "firmware"
> +  "file"
> +  "data"
> +] lib.id

I did mistake this old comment for a new one tbh, but it was a response to the [preceding comment](https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2512292943) in this thread.
It's just fyi, and sorry for the noise.
