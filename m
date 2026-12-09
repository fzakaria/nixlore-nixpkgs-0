From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Dec 2026 06:33:43 +0000
Message-ID: <552103.rc4852533840@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4851219908@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4851219908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4852533840
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
> @@ -0,0 +1,252 @@
> [...]
> +{
> +  services.stalwart.provision =
> +    let
> +      variant = type: value: { "@type" = type; } // value;
> +    in
> +    {
> +      enable = true;
> +      urls = [ "http://127.0.0.1:8080/" ];

mm! good catch! thank you
