From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Mon, 09 Feb 2026 19:58:31 +0000
Message-ID: <481927.rc2784251645@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2784251645
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,451 @@
> [...]
> +      description = "Group under which PdfDing runs";
> +    };
> +
> +    hostName = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";
> +      example = "pdfding.example.com";
> +      description = "Listen adress for PdfDing";

```suggestion
      description = "Listen address for PdfDing";
```
