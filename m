From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: 9.5.1 -> 9.7.1
Date: Sun, 30 Aug 2026 17:08:10 +0000
Message-ID: <557979.c5470087957@nixpkgs.nixlore.dev>
In-Reply-To: <557979@nixpkgs.nixlore.dev>
References: <557979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557979#issuecomment-5470087957
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this when running the mitmCache.updateScript for pkl

```
* What went wrong:
Execution failed for task ':pkl-executor:nixDownloadDeps' (registered in initialization script '/nix/store/wdw15x3256w3gv7jkjmaz211q3344xvc-init-deps.gradle').
> Could not resolve all files for configuration ':pkl-executor:testCompileClasspath'.
   > Did not resolve 'org.slf4j:slf4j-simple:1.7.36' which is part of the dependency lock state
   > Could not resolve org.slf4j:slf4j-simple:1.7.36.
     Required by:
         project ':pkl-executor'
      > Could not resolve org.slf4j:slf4j-simple:1.7.36.
         > Could not get resource 'https://repo.maven.apache.org/maven2/org/slf4j/slf4j-simple/1.7.36/slf4j-simple-1.7.36.pom'.
            > Could not GET 'https://repo.maven.apache.org/maven2/org/slf4j/slf4j-simple/1.7.36/slf4j-simple-1.7.36.pom'.
               > repo.maven.apache.org:443 failed to respond
> There is 1 more failure with an identical cause.
```
