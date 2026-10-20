From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: default withLdns to false
Date: Tue, 20 Oct 2026 19:48:48 +0000
Message-ID: <571725.rc4329554471@nixpkgs.nixlore.dev>
In-Reply-To: <571725.patch.0e0e7648c15b@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev> <571725.patch.0e0e7648c15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725#discussion_r4329554471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -30,7 +30,7 @@
>    libredirect,
>    etcDir ? null,
>    withKerberos ? false,
> -  withLdns ? true,
> +  withLdns ? false,

A very short comment here would be good, also mentioning what none standard line is required
