From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zaread: init at 0-unstable-2025-11-11
Date: Tue, 30 Dec 2025 00:05:37 +0000
Message-ID: <464049.rc2651967589@nixpkgs.nixlore.dev>
In-Reply-To: <464049.patch.85e512b29615@nixpkgs.nixlore.dev>
References: <464049@nixpkgs.nixlore.dev> <464049.patch.85e512b29615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464049#discussion_r2651967589
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zaread/package.nix b/pkgs/by-name/za/zaread/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = name;
> +  version = "0-unstable-2025-11-11";
> +
> +  src = fetchFromGitHub {
> +    owner = "paoloap";
> +    repo = name;

```suggestion
    repo = "zaread";
```
