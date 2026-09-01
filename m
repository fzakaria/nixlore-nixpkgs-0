From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach, firefox: apply RFC169 terminology
Date: Tue, 01 Sep 2026 22:18:35 +0000
Message-ID: <558621.rc3908923130@nixpkgs.nixlore.dev>
In-Reply-To: <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
References: <558621@nixpkgs.nixlore.dev> <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558621#discussion_r3908923130
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -88,20 +88,20 @@ let
> [...]
> -      pipewireSupport = browser.pipewireSupport or false;
> -      sndioSupport = browser.sndioSupport or false;
> -      jackSupport = browser.jackSupport or false;
> +      withGSSAPI = browser.withGSSAPI or false;
> +      withALSA = browser.withALSA or false;
> +      withPipewire = browser.withPipewire or false;
> +      withSndio = browser.withSndio or false;
> +      withJACK = browser.withJack or false;

`browser.withJACK`?
