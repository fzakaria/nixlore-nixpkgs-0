From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Sat, 30 May 2026 09:00:33 +0000
Message-ID: <521877.rc3328488170@nixpkgs.nixlore.dev>
In-Reply-To: <521877.patch.02ce1b0dd607@nixpkgs.nixlore.dev>
References: <521877@nixpkgs.nixlore.dev> <521877.patch.02ce1b0dd607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521877#discussion_r3328488170
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,108 @@
> [...]
> +        User = "hysteria";
> +        Group = "hysteria";
> +        WorkingDirectory = "/var/lib/hysteria";
> +        StateDirectory = "hysteria";
> +        StateDirectoryMode = "0750";
> +
> +        ExecStart = [
> +          ""

Is this intended?
