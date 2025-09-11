From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Thu, 11 Sep 2025 05:02:08 +0000
Message-ID: <441904.rc2338575587@nixpkgs.nixlore.dev>
In-Reply-To: <441904.rc2338565523@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.rc2338565523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r2338575587
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      --set BROWSER_VERSION ${google-chrome.version} \
> +      --set-default GEOMETRY "1360x1020x16" \
> +      --set-default VNC_PASS "vncpassw0rd!" \
> +      --set-default DETACHED_CHILD_PROC "1"
> +  '';
> +
> +  meta = {
> +    description = "A simplified browser-based crawling system";

I think that tagline is meant as a comparison to Browsertrix proper, which is a Kubernetes application. I'm fine changing this though.
