From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Sun, 17 May 2026 19:16:43 +0000
Message-ID: <503858.rc3255336801@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3255336801
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,237 @@
> [...]
> +where the decrypted secret will be available from on the target host.
> +
> +The function then replaces all occurrences of such an attrset with a uniquely identified placeholder
> +string whose exact value is an implementation detail:
> +
> +```nix
> +{
> +  mysecret = "a unique placholder";

Maybe:

```suggestion
  mysecret = /* some unique placeholder */;
```
