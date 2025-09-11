From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mellea: init at 0.0.3
Date: Thu, 11 Sep 2025 06:14:27 +0000
Message-ID: <441366.rc2338774400@nixpkgs.nixlore.dev>
In-Reply-To: <441366.patch.42de527d7d1b@nixpkgs.nixlore.dev>
References: <441366@nixpkgs.nixlore.dev> <441366.patch.42de527d7d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441366#discussion_r2338774400
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mellea/default.nix b/pkgs/development/python-modules/mellea/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  # Skip running tests because they require all optional dependencies,
> +  # many of which are not available in nixpkgs yet.
> +  doCheck = false;
> +
> +  meta = {
> +    changelog = "https://github.com/generative-computing/mellea/blob/${src.tag}/CHANGELOG.md";
> +    description = "A library for writing generative programs";

```suggestion
    description = "Library for writing generative programs";
```
