From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: 25.4.0 -> 26.2.0
Date: Tue, 31 Mar 2026 11:22:19 +0000
Message-ID: <501714.rc3015243881@nixpkgs.nixlore.dev>
In-Reply-To: <501714.patch.690e0232535c@nixpkgs.nixlore.dev>
References: <501714@nixpkgs.nixlore.dev> <501714.patch.690e0232535c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501714#discussion_r3015243881
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
> @@ -15,10 +15,10 @@ buildGoModule {
>      owner = "ory";
>      repo = "keto";
>      rev = "v${version}";

Non-blocking nit (this PR didn't even touch it), but generally `tag` is preferred here:

```suggestion
    tag = "v${version}";
```
