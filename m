From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberia: init at 0.2.8
Date: Sat, 04 Jul 2026 18:39:19 +0000
Message-ID: <515090.rc3523682838@nixpkgs.nixlore.dev>
In-Reply-To: <515090.rc3383886719@nixpkgs.nixlore.dev>
References: <515090@nixpkgs.nixlore.dev> <515090.rc3383886719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515090#discussion_r3523682838
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyberia/package.nix b/pkgs/by-name/cy/cyberia/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +  cargoHash = "sha256-LM/bqklNHIIFdhSYT4ndtB9j3uX7XYWL5fHZTxyeJ84=";
> +
> +  npmDeps = fetchNpmDeps {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";

@SuperSandro2000 I tried looking into this again, and i still dont know if i should or what version i should set it to, so please either let me know, or resolve this conversation.
