From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Thu, 16 Jul 2026 20:06:47 +0000
Message-ID: <542689.rc3598576449@nixpkgs.nixlore.dev>
In-Reply-To: <542689.rc3598532738@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.rc3598532738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3598576449
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -1,48 +1,54 @@
> [...]
> +  nim,
> +  useSystemNim ? true,
> +}:
> +buildNimPackage (finalAttrs: {
> +
> +  pname = "nimble";
> +  version = "0.24.1";
> +

Are you saying specifically between `buildNimPackage` and `pname`?

I guess that's just how I tend to format for readability (for context: I was testing via overlay in my system flake and copied over the `package.nix`).
