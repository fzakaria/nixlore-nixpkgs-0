From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 19:41:31 +0000
Message-ID: <567985.rc4126322303@nixpkgs.nixlore.dev>
In-Reply-To: <567985.rc4126242787@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.rc4126242787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126322303
X-GitHub-Login: KFearsoff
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

It is used in the Dockerfile build (which we used as a reference for the Nix packaging): https://github.com/fiso64/sockseek/blob/master/Dockerfile#L14

Not super sure what it does, but seems like it generates the help pages?
