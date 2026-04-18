From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agentop: init at 0.1.2
Date: Sat, 18 Apr 2026 02:49:04 +0000
Message-ID: <509351.rc3104345717@nixpkgs.nixlore.dev>
In-Reply-To: <509351.patch.f2cab930b30c@nixpkgs.nixlore.dev>
References: <509351@nixpkgs.nixlore.dev> <509351.patch.f2cab930b30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509351#discussion_r3104345717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agentop/package.nix b/pkgs/by-name/ag/agentop/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.1.2";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mohitmishra786";
> +    repo = "agentop";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
