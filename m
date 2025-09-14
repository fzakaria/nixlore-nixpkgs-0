From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 14 Sep 2025 19:06:43 +0000
Message-ID: <440513.rc2347515344@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.28a4aacb93a4@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.28a4aacb93a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2347515344
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "otterwiki";
> +  version = "2.14.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "redimp";
> +    repo = "otterwiki";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
