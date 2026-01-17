From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stock-tui: init at 0.1.0
Date: Sat, 17 Jan 2026 22:23:31 +0000
Message-ID: <480913.rc2701744536@nixpkgs.nixlore.dev>
In-Reply-To: <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev> <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913#discussion_r2701744536
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stock-tui/package.nix b/pkgs/by-name/st/stock-tui/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule {
> +  pname = "stock-tui";
> +  version = "0-unstable-2024-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "ni5arga";
> +    repo = "stock-tui";
> +    rev = "0a397d266c98f46fd7ed9128935164116794870a";

Since you are the owner of the project, could you please tag commits so we can pin it here?
