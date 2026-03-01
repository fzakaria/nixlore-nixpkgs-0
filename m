From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-capture: init at 1.3.2
Date: Sun, 01 Mar 2026 08:18:37 +0000
Message-ID: <493358.rc2868642710@nixpkgs.nixlore.dev>
In-Reply-To: <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
References: <493358@nixpkgs.nixlore.dev> <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493358#discussion_r2868642710
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmate-capture/package.nix b/pkgs/by-name/ch/checkmate-capture/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  proxyVendor = true;
> +  vendorHash = "sha256-XE011U2sI1kj7VnMjhZoxWakXMQGhIuFSCYUIjhefOQ=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Hardware monitoring agent that collect and expose it through a RESTful API.";

```suggestion
    description = "A monitoring agent that collects and exposes hardware information through a RESTful API";
```
https://github.com/NixOS/nixpkgs/blob/86db83c8b7c9313690da91347c0c74893fdccbd2/pkgs/README.md?plain=1#L494

also slightly reworded for clarity
