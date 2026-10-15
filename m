From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 05:19:17 +0000
Message-ID: <569770.rc4279328976@nixpkgs.nixlore.dev>
In-Reply-To: <569770.r5528479445@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.r5528479445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4279328976
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +      outputHash =
> +        {
> +          x86_64-linux = "sha256-KxeLuCby1hAuivKR2fm28w4yARbfSNAawoWQmSyC2qw=";
> +          aarch64-linux = "sha256-XYhu1rRzKgWn7e81Tb9UEWnynfufcWts3mbVfhNnlB4=";
> +          aarch64-darwin = "sha256-9ono+6xUAXAwykZ0s2k+usO4R654exY2JBy3PPhTVbk=";
> +        }
> +        .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");

```suggestion
      outputHash = "only one output hash"
```
