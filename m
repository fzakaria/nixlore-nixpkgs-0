From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 11:48:53 +0000
Message-ID: <527698.rc3372939773@nixpkgs.nixlore.dev>
In-Reply-To: <527698.patch.b2be0d99ea0f@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.patch.b2be0d99ea0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3372939773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    makeWrapper ${lib.getExe nodejs} $out/bin/mail-tlsa-check-exporter \
> +      --append-flag $out/libexec/index.mjs
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Validate SMTP / IMAP server certificates against a TLSA record as a Prometheus-compatible exporter";

```suggestion
    description = "Validate SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter";
```
