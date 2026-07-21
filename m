From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefighter: init at 1.2.0
Date: Tue, 21 Jul 2026 15:42:51 +0000
Message-ID: <543521.rc3623553136@nixpkgs.nixlore.dev>
In-Reply-To: <543521.patch.7f0c62387878@nixpkgs.nixlore.dev>
References: <543521@nixpkgs.nixlore.dev> <543521.patch.7f0c62387878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543521#discussion_r3623553136
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefighter/package.nix b/pkgs/by-name/fi/firefighter/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "firefighter";
> +  version = "1.2.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "esr";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
This is the preferred pattern.
