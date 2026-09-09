From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 13:18:33 +0000
Message-ID: <559588.rc3968876502@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3966706982@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3966706982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968876502
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.md b/nixos/modules/services/networking/netbird/netbird-relay.md
> @@ -0,0 +1,114 @@
> +# Netbird Relay {#module-services-netbird-relay}
> +
> +The Netbird Relay service is a TURN server. The purpose of the Relay service is to gracefully implement a "Plan B" by relaying traffic between peers when a direct point-to-point connection is not possible.

I think thats referencing the old coturn based setup. The new internal relay uses a custom protocol. https://github.com/netbirdio/netbird/blob/269cbadfeb43a611423d461b666b65973d67be56/relay/doc.go#L7
