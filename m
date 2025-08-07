From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] komari-agent: init at 1.0.32
Date: Thu, 07 Aug 2025 13:22:20 +0000
Message-ID: <431743.rc2260326390@nixpkgs.nixlore.dev>
In-Reply-To: <431743.patch.bb7791a1df35@nixpkgs.nixlore.dev>
References: <431743@nixpkgs.nixlore.dev> <431743.patch.bb7791a1df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431743#discussion_r2260326390
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komari-agent/package.nix b/pkgs/by-name/ko/komari-agent/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildGoModule rec {
> +  pname = "komari-agent";
> +  version = "1.0.32";
> +
> +  src = fetchFromGitHub {
> +    owner = "komari-monitor";
> +    repo = "komari-agent";
> +    rev = version;

```suggestion
    tag = version;
```
