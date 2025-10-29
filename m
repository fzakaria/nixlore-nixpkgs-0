From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 13:34:43 +0000
Message-ID: <456521.rc2473101840@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.baabd9c99291@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.baabd9c99291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2473101840
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterodactyl-wings/package.nix b/pkgs/by-name/pt/pterodactyl-wings/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/pterodactyl/wings/system.Version=${version}"
> +  ];
> +
> +  meta = {
> +    description = "The server control plane for Pterodactyl Panel. Written from the ground-up with security, speed, and stability in mind.";

```suggestion
    description = "Server control plane for Pterodactyl Panel";
```
