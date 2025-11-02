From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sun, 02 Nov 2025 17:58:57 +0000
Message-ID: <457402.rc2484932110@nixpkgs.nixlore.dev>
In-Reply-To: <457402.rc2483154498@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.rc2483154498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2484932110
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10807,6 +10807,44 @@ with pkgs;
>  
>    confclerk = libsForQt5.callPackage ../applications/misc/confclerk { };
>  
> +  copyparty-min = copyparty.override {

I've made this change, and I'm fine with this getting merged either way, but

it's worth noting that with each variant as a separate file in pkgs/by-name, `copyparty-min.override { bla }` no longer works. Is there any better option?
