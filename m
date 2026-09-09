From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 11:57:20 +0000
Message-ID: <559588.rc3968053569@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3966706982@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3966706982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968053569
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.md b/nixos/modules/services/networking/netbird/netbird-relay.md
> @@ -0,0 +1,114 @@
> +# Netbird Relay {#module-services-netbird-relay}
> +
> +The Netbird Relay service is a TURN server. The purpose of the Relay service is to gracefully implement a "Plan B" by relaying traffic between peers when a direct point-to-point connection is not possible.

I took it from their docs.
https://docs.netbird.io/about-netbird/how-netbird-works#relay-service

I think the 443 thing is a layer they added on top, so you can serve https directly without needed a reverse proxy. It does let's encrypt as well.
