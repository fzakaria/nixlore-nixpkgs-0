From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sun, 28 Jun 2026 11:02:48 +0000
Message-ID: <535695.rc3487762312@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3487762312
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,50 @@ in
> [...]
> +
> +      reloadSignal = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "SIGHUP";
> +        description = ''
> +          Configures the reload signal to send to the service manager.
> +          Note: Setting this will set the respective setting for the type of notificationProtocol you want to use.

this option should not impact notification protocol
