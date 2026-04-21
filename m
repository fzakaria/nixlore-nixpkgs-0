From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] passff-host: 1.2.4 -> 1.2.5
Date: Tue, 21 Apr 2026 10:39:55 +0000
Message-ID: <512024.rc3116826649@nixpkgs.nixlore.dev>
In-Reply-To: <512024.patch.8a6e8ebac697@nixpkgs.nixlore.dev>
References: <512024@nixpkgs.nixlore.dev> <512024.patch.8a6e8ebac697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512024#discussion_r3116826649
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passff-host/package.nix b/pkgs/by-name/pa/passff-host/package.nix
> @@ -1,20 +1,21 @@
> [...]
> -    owner = "passff";
> +  src = fetchFromCodeberg {
> +    owner = "PassFF";
>      repo = "passff-host";
> -    rev = finalAttrs.version;
> -    sha256 = "sha256-P5h0B5ilwp3OVyDHIOQ23Zv4eLjN4jFkdZF293FQnNE=";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-8EThigW6uD5I4YmZYB2uNqdRzqqAHbULNY1UGA0vfAY=";

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgitea

hash is currently preferred
