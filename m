From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxicloud: init at 0.5.5
Date: Sun, 19 Apr 2026 17:40:28 +0000
Message-ID: <511236.rc3107236629@nixpkgs.nixlore.dev>
In-Reply-To: <511236.patch.2a56352698e5@nixpkgs.nixlore.dev>
References: <511236@nixpkgs.nixlore.dev> <511236.patch.2a56352698e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511236#discussion_r3107236629
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "0.5.5";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DioCrafts";
> +    repo = "OxiCloud";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
