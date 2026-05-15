From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.23 -> 0.0.24
Date: Fri, 15 May 2026 14:11:35 +0000
Message-ID: <520447.rc3248750932@nixpkgs.nixlore.dev>
In-Reply-To: <520447.patch.9221721cea5b@nixpkgs.nixlore.dev>
References: <520447@nixpkgs.nixlore.dev> <520447.patch.9221721cea5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520447#discussion_r3248750932
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix

```suggestion

      # Upstream bumps package.json versions after tagging releases, then applies
      # the same bump in the release workflow before building artifacts.
      node scripts/update-release-package-versions.ts ${finalAttrs.version}
```
