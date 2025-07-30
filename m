From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.fellow: init at 0.3.2
Date: Wed, 30 Jul 2025 07:35:53 +0000
Message-ID: <429529.rc2241789537@nixpkgs.nixlore.dev>
In-Reply-To: <429529.rc2241570532@nixpkgs.nixlore.dev>
References: <429529@nixpkgs.nixlore.dev> <429529.rc2241570532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429529#discussion_r2241789537
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  owner = "NewsGuyTor";
> +  domain = "fellow";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "NewsGuyTor";
> +    repo = "FellowAiden-HomeAssistant";
> +    rev = "2268880c7727b1d2e488dcebbdc5b2675d664ddf";

Then maybe use `unstableGitUpdater`. Or `nix-update-script` with `extraArgs = [ "--version=unstable" ]`.
