From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gravit: drop
Date: Sat, 10 Oct 2026 18:26:45 +0000
Message-ID: <571717.rc4238729064@nixpkgs.nixlore.dev>
In-Reply-To: <571717.rc4237955651@nixpkgs.nixlore.dev>
References: <571717@nixpkgs.nixlore.dev> <571717.rc4237955651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571717#discussion_r4238729064
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
> @@ -11,7 +11,7 @@
>    libGLU,
>    libGL,
>    libpng,

`math.pow` is provided in lua5_5_compat (since https://github.com/NixOS/nixpkgs/pull/570018) so that doesn’t necessarily need to be patched.
