From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 18 May 2026 21:19:54 +0000
Message-ID: <503858.rc3262231001@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3255337576@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3255337576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3262231001
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,237 @@
> [...]
> +
> +From this new representation, the function generates the configuration file in the expected output format
> +and this gets stored in the nix store.
> +For example in JSON format:
> +
> +```json
> +{
> +  "mysecret": "a unique placholder"

The goal was to obfuscate the format used by the placeholder but I’m not sure it’s useful to hide it.
