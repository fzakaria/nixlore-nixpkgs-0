From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-tail: init at 1.2.0
Date: Mon, 28 Jul 2025 19:53:44 +0000
Message-ID: <429152.rc2237728906@nixpkgs.nixlore.dev>
In-Reply-To: <429152.patch.c35fe9cd064c@nixpkgs.nixlore.dev>
References: <429152@nixpkgs.nixlore.dev> <429152.patch.c35fe9cd064c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429152#discussion_r2237728906
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "pass-tail";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "palortoff";
> +    repo = "pass-extension-tail";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
