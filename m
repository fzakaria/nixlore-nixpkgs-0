From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearmulator: init at 2.1.1
Date: Wed, 01 Jul 2026 13:24:28 +0000
Message-ID: <478311.rc3506261820@nixpkgs.nixlore.dev>
In-Reply-To: <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
References: <478311@nixpkgs.nixlore.dev> <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478311#discussion_r3506261820
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearmulator/package.nix b/pkgs/by-name/ge/gearmulator/package.nix

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
This is required for new packages.
