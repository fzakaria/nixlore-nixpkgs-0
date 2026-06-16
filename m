From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alps: 2022-10-18 -> 1
Date: Tue, 16 Jun 2026 11:26:42 +0000
Message-ID: <529858.rc3420312966@nixpkgs.nixlore.dev>
In-Reply-To: <529858.patch.b0f64c492879@nixpkgs.nixlore.dev>
References: <529858@nixpkgs.nixlore.dev> <529858.patch.b0f64c492879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529858#discussion_r3420312966
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -1,151 +1,106 @@
> [...]
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "services" "alps" "port" ] ''
> +      Use `services.alps.settings.server.addr` instead.
> +    '')
> +    (lib.mkRemovedOptionModule [ "services" "alps" "bindIP" ] ''
> +      Use `services.alps.settings.server.addr` instead.
> +    '')
> +    (lib.mkRemovedOptionModule [ "services" "alps" "theme" ] "")

Looks like a message is missing here.
