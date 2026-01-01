From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Thu, 01 Jan 2026 10:27:15 +0000
Message-ID: <475836.rc2656249248@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2656249248
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -253,4 +256,61 @@ in
> [...]
> +          LoadCredentialEncrypted = optionalStr;
> +          SetCredential = optionalStr;
> +          SetCredentialEncrypted = optionalStr;
> +          ImportCredential = optionalStr;
> +        };
> +    })
> +  ]);
> +  credentialConfig =

Please excuse my ignorance here ... I would like to unit tests this but I don't know where such tests would live.
