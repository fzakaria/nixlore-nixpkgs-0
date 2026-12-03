From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 16:53:19 +0000
Message-ID: <569488.rc4788201478@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788201478
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +      };
> +    };
> +  };
> +}
> +```
> +
> +The consumer reads the resource from `response`.
> +In the example, the path of the secret file is `cfg.passwordSecret.response.path`.

Isn't this material for the last section? If you want to keep the overview, you should prefix it to explain your procedure: declare the consumer, declare the producer, wire them up. Otherwise these two sentences make no sense in this context. And with the preamble they don't even need to be here.
