From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Tue, 27 Oct 2026 23:16:05 +0000
Message-ID: <578155.rc4395255381@nixpkgs.nixlore.dev>
In-Reply-To: <578155.rc4391600469@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.rc4391600469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4395255381
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libxi,
> +  libpulseaudio,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "asciipat";
> +  version = "1.7";

It looks like this package won't be updated anymore.
I think it's best to pin it to the latest commit if no problem on that build: bd3bd7c4eebddc90c3aa793b14b4a9ff11b2637c

and set the version to 1.7-unstable-2022-5-22
