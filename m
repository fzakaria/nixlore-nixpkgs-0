From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Sat, 01 Nov 2025 20:16:36 +0000
Message-ID: <457573.rc2483898626@nixpkgs.nixlore.dev>
In-Reply-To: <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev> <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#discussion_r2483898626
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -20,14 +20,38 @@ in
> [...]
> +      description = "Path to a file containing the secret API key to use when modifying DNS records.";
> +    };
>      settings = {
>        apiKey = lib.mkOption {
>          type = lib.types.str;
> -        description = "API key to use when modifying DNS records.";
> +        default = "";
> +        example = "1234567890";

```suggestion
```
this is not an accurate example for an API key, it will confuse people

just leave it blank, same for secretApiKey
