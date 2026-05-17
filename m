From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Sun, 17 May 2026 19:14:04 +0000
Message-ID: <503858.rc3255333317@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3255333317
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,237 @@
> [...]
> +while avoiding storing the clear text secrets in the nix store.
> +Out of band tools are still needed to copy or generate those secrets on the target host as mentioned above.
> +
> +The functions expect multiple arguments which are covered in details in their respective documentation.
> +To follow this section, it is enough to know they accept:
> +
> +- The configuration file as nix expression,
> +- a generator function `a -> string` to generate the configuration from in wanted format,

```suggestion
- a generator function `a -> string` to serialize the configuration from Nix to the wanted format,
```
