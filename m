From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] obsidian-headless: init at 0.0.9
Date: Sun, 12 Apr 2026 22:03:18 +0000
Message-ID: <508487.rc3070235801@nixpkgs.nixlore.dev>
In-Reply-To: <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev> <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487#discussion_r3070235801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "obsidian-headless";
> +  version = "0.0.9";
> +  revision = "5f51535b744625ee2cf47d61f704d4d9276590b7";
> +
> +  src = fetchFromGitHub {
> +    owner = "obsidianmd";
> +    repo = "obsidian-headless";
> +    rev = "${finalAttrs.revision}";

```suggestion
    rev = "5f51535b744625ee2cf47d61f704d4d9276590b7";
```
