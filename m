From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Mon, 04 May 2026 04:14:51 +0000
Message-ID: <490587.rc3179365282@nixpkgs.nixlore.dev>
In-Reply-To: <490587.rc3178662340@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.rc3178662340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3179365282
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -428,21 +429,63 @@ in
> [...]
> +                      mode = "yaml";
> +                      filename = "ui-lovelace.yaml";
> +                      title = "Overview";
> +                      icon = "mdi:view-dashboard";
> +                      show_in_sidebar = true;
> +                    };
> +                  }
> +                '';

Done
