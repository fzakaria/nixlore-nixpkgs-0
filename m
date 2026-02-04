From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 04 Feb 2026 14:57:43 +0000
Message-ID: <425872.c3847951340@nixpkgs.nixlore.dev>
In-Reply-To: <425872@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#issuecomment-3847951340
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Did `nix-build -A booklore.mitmCache.updateScript && ./result` work reliably for you? I've been trying to do a version bump, but I can't even produce a `deps.json` from an unmodified copy of your branch. The failures look like:~

```
A problem occurred configuring root project 'booklore-api'.
> Could not resolve all artifacts for configuration 'classpath'.
   > Could not find kotlin-reflect-2.0.21.jar (org.jetbrains.kotlin:kotlin-reflect:2.0.21).
     Searched in the following locations:
         https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-reflect/2.0.21/kotlin-reflect-2.0.21.jar
```

~The "missing" `.jar`s changes every time.~

Weird, it's working fine now.
