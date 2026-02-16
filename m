From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Mon, 16 Feb 2026 22:56:49 +0000
Message-ID: <487983.rc2814300748@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2794145072@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2794145072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2814300748
X-GitHub-Login: jmmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-agent-switcher/package.nix b/pkgs/by-name/ss/ssh-agent-switcher/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ssh-agent-switcher";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "jmmv";
> +    repo = "ssh-agent-switcher";
> +    rev = "ssh-agent-switcher-${version}";

Done.
