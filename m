From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Mon, 03 Aug 2026 01:51:05 +0000
Message-ID: <516682.rc3700899349@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#discussion_r3700899349
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
> @@ -30,13 +30,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "logseq";

```suggestion
  pname = "logseq-og";
```
