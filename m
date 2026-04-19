From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: convert most of radio to by-name
Date: Sun, 19 Apr 2026 23:50:24 +0000
Message-ID: <510598.rc3107709429@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598#discussion_r3107709429
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix b/pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix
> @@ -0,0 +1,25 @@
> +{
> +  rtl-sdr,
> +  fetchFromGitHub,
> +}:
> +
> +rtl-sdr.overrideAttrs (

So like this one would be `(rtl-sdr.override args).overrideAttrs ...`

If you want an example of how I did this earlier, check out Mattermost.
