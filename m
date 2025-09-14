From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.types-regex: init at 2025.9.1.20250903
Date: Sun, 14 Sep 2025 20:39:31 +0000
Message-ID: <442963.rc2347565446@nixpkgs.nixlore.dev>
In-Reply-To: <442963.rc2347498440@nixpkgs.nixlore.dev>
References: <442963@nixpkgs.nixlore.dev> <442963.rc2347498440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442963#discussion_r2347565446
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7103,6 +7103,18 @@
> [...]
> +  dwoffinden = {
> +    email = "daw@hey.com";
> +    github = "dwoffinden";
> +    githubId = 1432131;
> +    name = "Daniel Woffinden";
> +    keys = [
> +      {
> +        longkeyid = "rsa4096/0xF3EA503B360FBD40";

Removed, thanks. Serves me right for reusing an old commit :sweat_smile: 

Seems it was removed in https://github.com/NixOS/nixpkgs/commit/c8cebff38b598a84466c387f694133585bba1a85
