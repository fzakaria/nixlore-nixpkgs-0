From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minuspod: init at 2.98.2
Date: Sat, 10 Oct 2026 22:13:58 +0000
Message-ID: <568344.rc4239391022@nixpkgs.nixlore.dev>
In-Reply-To: <568344.patch.5e28b7574fcc@nixpkgs.nixlore.dev>
References: <568344@nixpkgs.nixlore.dev> <568344.patch.5e28b7574fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568344#discussion_r4239391022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/minuspod.nix b/nixos/modules/services/misc/minuspod.nix
> @@ -0,0 +1,182 @@
> [...]
> +          OPENAI_BASE_URL = "http://127.0.0.1:11434/v1";
> +          OPENAI_MODEL = "qwen3:14b";
> +          WHISPER_BACKEND = "openai-api";
> +          WHISPER_API_BASE_URL = "https://api.groq.com/openai/v1";
> +        };
> +        description = ''
> +          Extra environment variables for MinusPod.
> +          Secrets should prefer `environmentFile`.

```suggestion
          Secrets should use `environmentFile`.
```
