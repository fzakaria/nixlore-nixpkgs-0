From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 20:46:08 +0000
Message-ID: <567985.rc4126865819@nixpkgs.nixlore.dev>
In-Reply-To: <567985.rc4126242787@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.rc4126242787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126865819
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "fiso64";
> +    repo = "sockseek";
> +    rev = "v${version}";
> +    hash = "sha256-ao+N9HASVDTk5fh5ikTABQdNYi6czyyKW3jeyJdw+bY=";
> +  };
> +
> +  projectFile = [
> +    "Sockseek.HelpGenerator/Sockseek.HelpGenerator.csproj"

From upstream, I think it's used to turn the README into `--help` output. Either way, better to leave it in.
