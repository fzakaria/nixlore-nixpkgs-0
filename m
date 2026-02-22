From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sops: 3.12.0 -> 3.12.1
Date: Sun, 22 Feb 2026 15:57:29 +0000
Message-ID: <492967.rc2838166412@nixpkgs.nixlore.dev>
In-Reply-To: <492967.patch.b6ad490e1808@nixpkgs.nixlore.dev>
References: <492967@nixpkgs.nixlore.dev> <492967.patch.b6ad490e1808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492967#discussion_r2838166412
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix

Now that we have a human handling this update, could you update the changelog link?

```suggestion
    changelog = "https://github.com/getsops/sops/blob/v${finalAttrs.version}/CHANGELOG.md";
```
