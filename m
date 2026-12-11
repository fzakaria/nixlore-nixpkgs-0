From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: ask for nix-build reproducer instead of flake.nix
Date: Fri, 11 Dec 2026 08:45:36 +0000
Message-ID: <600679.rc4885319145@nixpkgs.nixlore.dev>
In-Reply-To: <600679.patch.1311e4c78fdd@nixpkgs.nixlore.dev>
References: <600679@nixpkgs.nixlore.dev> <600679.patch.1311e4c78fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600679#discussion_r4885319145
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211084536.thns2HgjU7Z3knWqcBxeUdUlty56OGp1jw7KlrWtnSQ@z>

> diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
> @@ -62,27 +62,15 @@ body:
>        description: |
>          A reproducer that another person can run is the fastest way to get this fixed.
>  
> -        Please paste a `flake.nix` that triggers the bug, pinned to the Nixpkgs revision you tested, and say which command triggers it.
> +        Please paste a nix-build command line that triggers the bug, with pinned Nixpkgs revision.

```suggestion
        Please paste a `nix-build` command line that triggers the bug, with the pinned Nixpkgs revision.
```
