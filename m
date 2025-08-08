From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talculate: init at 0.2.0
Date: Fri, 08 Aug 2025 18:29:50 +0000
Message-ID: <428421.rc2263746631@nixpkgs.nixlore.dev>
In-Reply-To: <428421.patch.797e118a69d2@nixpkgs.nixlore.dev>
References: <428421@nixpkgs.nixlore.dev> <428421.patch.797e118a69d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428421#discussion_r2263746631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talculate/package.nix b/pkgs/by-name/ta/talculate/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pname = "talculate";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nooneknowspeter";
> +    repo = "talculate";
> +    rev = version;

```suggestion
    tag = version;
```
for a tag use tag
