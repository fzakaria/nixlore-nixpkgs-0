From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calcli: init at 0.1.2
Date: Sun, 22 Mar 2026 21:40:53 +0000
Message-ID: <502158.rc2972132737@nixpkgs.nixlore.dev>
In-Reply-To: <502158.patch.dbfc3aab38ac@nixpkgs.nixlore.dev>
References: <502158@nixpkgs.nixlore.dev> <502158.patch.dbfc3aab38ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502158#discussion_r2972132737
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoHash = "sha256-XMpYNeu24cQ9dYpmNYwFqFZ54xx4WcYO2jDq0WpEiSQ=";
> +
> +  meta = with lib; {
> +    description = "A lightweight TUI scientific calculator with Vi-style keybindings";
> +    homepage = "https://github.com/Siphcy/calcli";
> +    license = licenses.mit;
> +    maintainers = [ ];

Do you want to add yourself to maintainers for the future?
