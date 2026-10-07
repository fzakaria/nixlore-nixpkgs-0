From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mitmdump: init module
Date: Wed, 07 Oct 2026 12:20:23 +0000
Message-ID: <430912.rc4206783638@nixpkgs.nixlore.dev>
In-Reply-To: <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev> <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912#discussion_r4206783638
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mitmdump/manual.md b/nixos/modules/services/networking/mitmdump/manual.md
> @@ -0,0 +1,200 @@
> [...]
> +Each `mitmdump` instance has its own systemd service which is only considered started
> +when the mitmdump instance has started listening on the expected port.
> +
> +Also, addons can be enabled with the `enabledAddons` option.
> +
> +## Getting Started {#module-services-mitmdump-getting-started}
> +
> +Let's assume a server is listening on port 8000

I'd suggest to write a prerequisites list. Use plain instruction, no `let's`
For the whole section 

-> `Use X` `configure X` `Run this command`
