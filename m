From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: set pname and version
Date: Sun, 01 Feb 2026 15:39:02 +0000
Message-ID: <485909.rc2751429221@nixpkgs.nixlore.dev>
In-Reply-To: <485909.patch.84c1ce817885@nixpkgs.nixlore.dev>
References: <485909@nixpkgs.nixlore.dev> <485909.patch.84c1ce817885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485909#discussion_r2751429221
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timetrap/package.nix b/pkgs/by-name/ti/timetrap/package.nix

```suggestion
pname = "timetrap";

ttBundlerApp = (bundlerApp.override { ruby = ruby_3_4; }) {
inherit pname;
```
