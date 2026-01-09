From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authsock-filter: init at 0.1.39
Date: Fri, 09 Jan 2026 09:18:22 +0000
Message-ID: <478334.rc2675431867@nixpkgs.nixlore.dev>
In-Reply-To: <478334@nixpkgs.nixlore.dev>
References: <478334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478334#discussion_r2675431867
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authsock-filter/package.nix b/pkgs/by-name/au/authsock-filter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "authsock-filter";
> +  version = "0.1.39";
> +
> +  src = fetchFromGitHub {
> +    owner = "kawaz";
> +    repo = "authsock-filter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
