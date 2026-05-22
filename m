From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 22 May 2026 06:55:47 +0000
Message-ID: <503858.rc3286459058@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3255336801@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3255336801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3286459058
X-GitHub-Login: ibizaman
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

Actually this does not pass the markdown linter. I'll replace by:
```nix
  mysecret = "<some unique placeholder>";
```
