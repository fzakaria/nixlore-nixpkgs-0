From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vikunja, vikunja-desktop: 0.24.6 -> 1.0.0
Date: Mon, 02 Feb 2026 16:36:34 +0000
Message-ID: <486294.rc2755242214@nixpkgs.nixlore.dev>
In-Reply-To: <486294.patch.a6cf63d68d3a@nixpkgs.nixlore.dev>
References: <486294@nixpkgs.nixlore.dev> <486294.patch.a6cf63d68d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486294#discussion_r2755242214
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -107,6 +107,7 @@ in
>        service = {
>          interface = ":${toString cfg.port}";
>          frontendurl = "${cfg.frontendScheme}://${cfg.frontendHostname}/";

The frontendurl does not do anything anymore, please remove it.
