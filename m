From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.9 -> 0.5.10
Date: Sun, 21 Jun 2026 08:01:31 +0000
Message-ID: <533664.rc3448100722@nixpkgs.nixlore.dev>
In-Reply-To: <533664.patch.47d2fffb5b40@nixpkgs.nixlore.dev>
References: <533664@nixpkgs.nixlore.dev> <533664.patch.47d2fffb5b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533664#discussion_r3448100722
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -38,17 +38,17 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "matrix-continuwuity";
> -  version = "0.5.9";
> +  version = "0.5.10";

```suggestion
  version = "0.5.10+1";
```

In the continuwuity Announcements channel on matrix there was a notice to use the tag 0.5.10+1 because of an allegedly broken nix workflow.
I haven't tested 0.5.10, but 0.5.10+1 is currently running on my matrix instance and is working as expected.
I think this one should be used instead. (I included the required hash changes below in the next comment)

Excerpt from the official announcement (#announcements:continuwuity.org)
```
If you are running Nix, you should instead update to v0.5.10+1 (the tag).
The new Nix workflow was broken and it was only noticed after v0.5.10 was tagged,
so v0.5.10+1 was tagged later to include the fixed workflow.
```
