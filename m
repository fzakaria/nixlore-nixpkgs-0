From: "justanoobcoder" <justanoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crx3rs: init at 0.2.1
Date: Sat, 19 Sep 2026 09:07:44 +0000
Message-ID: <564837.rc4052736072@nixpkgs.nixlore.dev>
In-Reply-To: <564837.patch.a6878862cb8e@nixpkgs.nixlore.dev>
References: <564837@nixpkgs.nixlore.dev> <564837.patch.a6878862cb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564837#discussion_r4052736072
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crx3rs/package.nix b/pkgs/by-name/cr/crx3rs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "crx3-rs";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ajYuW9FfYzF7nbszXAS9KhhFGZcJoXGk34uaPKGeWLs=";
> +  };
> +
> +  cargoHash = "sha256-e+sVyE2O1iYDOgN/vJfH2gwLE87T3E0TF7RdeCTLHhg=";
> +
> +  PROTOC = "${protobuf}/bin/protoc";

```suggestion
  env = {
    PROTOC = lib.getExe' protobuf "protoc";
  };

```
