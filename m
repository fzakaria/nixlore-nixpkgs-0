From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tcprelay: init at 0.1.0
Date: Sat, 09 May 2026 13:52:13 +0000
Message-ID: <517418.rc3213232977@nixpkgs.nixlore.dev>
In-Reply-To: <517418.patch.5ffdfbcba4b1@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev> <517418.patch.5ffdfbcba4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418#discussion_r3213232977
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "tcprelay";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "overhead";
> +    repo = "tcp-relay";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
