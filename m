From: "Badya" <Badya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Mon, 23 Feb 2026 14:59:14 +0000
Message-ID: <435169.rc2841334543@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2841334543
X-GitHub-Login: Badya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix

this path is different on darwin systems
```
chmod +x $out/lib/kotlin-lsp/jre/Contents/Home/bin/java
```

I'd suggest declaring similar to my PR
https://github.com/NixOS/nixpkgs/pull/492163/changes#diff-0317ed1f782055d57bad91c5c56282ba1e3f8e324f86a2fab5cb02882fc82dd3R29-R39

I've tested it on darwin with `java_bin_path` fix and it works fine
