From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Sat, 21 Feb 2026 23:05:20 +0000
Message-ID: <485978.rc2836789405@nixpkgs.nixlore.dev>
In-Reply-To: <485978.patch.a9a048bc4aa7@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev> <485978.patch.a9a048bc4aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#discussion_r2836789405
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llmster/package.nix b/pkgs/by-name/ll/llmster/package.nix

```suggestion
    hash = manifest.checksums.${platform};
```
nit
