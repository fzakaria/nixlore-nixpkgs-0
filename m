From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownfmt: init at 1.1-unstable-2023-10-25
Date: Sun, 15 Nov 2026 18:07:32 +0000
Message-ID: <572543.rc4579547667@nixpkgs.nixlore.dev>
In-Reply-To: <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
References: <572543@nixpkgs.nixlore.dev> <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572543#discussion_r4579547667
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownfmt/package.nix b/pkgs/by-name/ma/markdownfmt/package.nix

```suggestion

  __structuredAttrs = true;

```
This is required to pass CI
