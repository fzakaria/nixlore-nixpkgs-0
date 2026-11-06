From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.icloud3: init at 3.7.7
Date: Fri, 06 Nov 2026 12:51:54 +0000
Message-ID: <582910.rc4492589569@nixpkgs.nixlore.dev>
In-Reply-To: <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
References: <582910@nixpkgs.nixlore.dev> <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582910#discussion_r4492589569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/package.nix b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    fido2
> +    srp
> +  ];
> +
> +  # The config flow reads self.AppleAcct in its error path before the flow has
> +  # assigned it, so a failed Apple Account login crashes instead of reporting
> +  # the error.
> +  patches = [ ./apple-acct-error.patch ];

If this is from an open PR https://github.com/gcobb321/icloud3/pulls please link it, otherwise please open a PR so that we can remove that patch in the future again
