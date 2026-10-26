From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Mon, 26 Oct 2026 03:21:03 +0000
Message-ID: <566699.rc4373681396@nixpkgs.nixlore.dev>
In-Reply-To: <566699.rc4290665557@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev> <566699.rc4290665557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#discussion_r4373681396
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ovn.md b/nixos/modules/virtualisation/ovn.md
> @@ -0,0 +1,274 @@
> [...]
> +          transport = "ssl";
> +          role = "ovn-controller";
> +        };
> +        administration = {
> +          address = "0.0.0.0";
> +          port = 16642;
> +          transport = "ssl";
> +          role = null;

Yes, documentation gives bad examples.
