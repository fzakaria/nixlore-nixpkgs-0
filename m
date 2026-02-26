From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: move aioquic v1.2.0 to top-level definitions
Date: Thu, 26 Feb 2026 22:30:06 +0000
Message-ID: <494462.rc2861594991@nixpkgs.nixlore.dev>
In-Reply-To: <494462.rc2861360962@nixpkgs.nixlore.dev>
References: <494462@nixpkgs.nixlore.dev> <494462.rc2861360962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494462#discussion_r2861594991
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -458,6 +458,16 @@ self: super: with self; {
>  
>    aioquic = callPackage ../development/python-modules/aioquic { };
>  
> +  aioquic_1_2_0 = self.aioquic.overrideAttrs rec {

true, true
