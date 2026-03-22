From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sun, 22 Mar 2026 13:07:56 +0000
Message-ID: <499612.rc2971506287@nixpkgs.nixlore.dev>
In-Reply-To: <499612.rc2971502332@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.rc2971502332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2971506287
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
> @@ -0,0 +1,106 @@
> [...]
> +    client.send_key("tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("kp_enter", 5)
> +    client.screenshot("stirling-pdf-version")

This would make it more maintainable.
