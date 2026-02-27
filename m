From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Fri, 27 Feb 2026 14:16:18 +0000
Message-ID: <494791.c3973188649@nixpkgs.nixlore.dev>
In-Reply-To: <494791@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#issuecomment-3973188649
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build `aarch64-linux` on my `x86_64-linux` machine via `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`

```
Could not determine the dependencies of task ':pkl-internal-intellij-plugin:test'.
> Could not resolve all files for configuration ':pkl-internal-intellij-plugin:intellijPlatformDependency'.
   > Could not resolve all dependencies for configuration ':pkl-internal-intellij-plugin:intellijPlatformDependency'.
      > Could not find idea:ideaIC:2025.2.3.
        Searched in the following locations:
          - https://repo.maven.apache.org/maven2/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://download.jetbrains.com/idea/ideaIC-2025.2.3-aarch64.tar.gz
          - https://download.jetbrains.com/idea/ideaIC-2025.2.3.aarch64.tar.gz
          - https://download.jetbrains.com/idea/2025.2.3/ideaIC-2025.2.3-aarch64.tar.gz
          - https://download.jetbrains.com/idea/2025.2.3/ideaIC-2025.2.3.aarch64.tar.gz
          - https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/snapshots/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://cache-redirector.jetbrains.com/intellij-dependencies/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://cache-redirector.jetbrains.com/plugins.jetbrains.com/maven/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
        Required by:
            project ':pkl-internal-intellij-plugin'
```

https://mvnrepository.com/artifact/com.jetbrains.intellij.idea/ideaIC/2025.2.3
