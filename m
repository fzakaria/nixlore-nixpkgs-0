From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drift: init at 0.6.1
Date: Mon, 23 Mar 2026 15:00:06 +0000
Message-ID: <501529.rc2975618124@nixpkgs.nixlore.dev>
In-Reply-To: <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
References: <501529@nixpkgs.nixlore.dev> <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501529#discussion_r2975618124
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drift/package.nix b/pkgs/by-name/dr/drift/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "drift";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "phlx0";
> +    repo = "drift";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jI6SFbOOp6iS0ERejcQE3YQNDTWTWpsMUCrJr/vKgRw=";

```suggestion
    hash = "sha256-CDQEeP/ZEr4rQcNjMMK692+45E8OCzkDp1JNlJVuokc=";
```
This should be the updated hash
