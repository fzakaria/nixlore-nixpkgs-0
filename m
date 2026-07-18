From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Sat, 18 Jul 2026 14:52:40 +0000
Message-ID: <542647.rc3608568648@nixpkgs.nixlore.dev>
In-Reply-To: <542647.patch.32311e8bc806@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.patch.32311e8bc806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3608568648
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "LLM4Rocq";
> +    repo = "rocq-mcp";
> +    rev = "4d76657d9af0dfc474c7e1eecc8434bf25d22b76";
> +    hash = "sha256-S+uDDNz2Mefif81JgL0R4bu6E0PmoJ8xVYPREubxvpo=";
> +  };
> +

```suggestion

  # Make TestMiniF2FSample read MINIF2F_WORKSPACE from env instead of a
  # hardcoded path. Remove when LLM4Rocq/rocq-mcp#32 merges.
  patches = [
    (fetchpatch2 {
      url = "https://github.com/LLM4Rocq/rocq-mcp/pull/32.patch?full_index=1";
      hash = "sha256-ANvd0iwLpUSokTloM5ZGQHoH8vXCmR8+8IvFLJlJ9e8=";
    })
  ];

```
