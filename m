From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: drop
Date: Tue, 19 May 2026 17:12:54 +0000
Message-ID: <510538.rc3268188107@nixpkgs.nixlore.dev>
In-Reply-To: <510538.patch.1dd8cb059a5d@nixpkgs.nixlore.dev>
References: <510538@nixpkgs.nixlore.dev> <510538.patch.1dd8cb059a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510538#discussion_r3268188107
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1044,10 +1044,6 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>    wrapper around Z-Wave JS to access it via a WebSocket. Available as
>    [services.zwave-js](#opt-services.zwave-js.enable).
>  
> -- [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server
> -  with minimal setup and support costs. Available as
> -  [services.honk](#opt-services.honk.enable).
> -

Let's revert this change, we shouldn't remove old release entries
