From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 15:15:52 +0000
Message-ID: <481927.rc2713030417@nixpkgs.nixlore.dev>
In-Reply-To: <481927@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713030417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/pdfding/minio.nix b/nixos/tests/web-apps/pdfding/minio.nix
> @@ -0,0 +1,153 @@
> [...]
> +      ];
> +    in
> +    {
> +      # not needed, only for manual interactive debugging
> +      virtualisation.memorySize = 4096;
> +      environment.systemPackages = with pkgs; [
> +        btop
> +        sysz

```suggestion
```
