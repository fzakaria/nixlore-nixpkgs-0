From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: migrate to by-name
Date: Tue, 17 Mar 2026 17:06:51 +0000
Message-ID: <498357.rc2948285818@nixpkgs.nixlore.dev>
In-Reply-To: <498357@nixpkgs.nixlore.dev>
References: <498357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498357#discussion_r2948285818
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptables-legacy/package.nix b/pkgs/by-name/ip/iptables-legacy/package.nix
> @@ -0,0 +1,162 @@
> +{

I think copying the entire package expression for a single option being `false` is a very bad idea.

I said it before, some variants of packages (versioned packages, variants with `.override`) don't fit well into the current model of by-name. I think forcing it into by-name isn't reasonable.
