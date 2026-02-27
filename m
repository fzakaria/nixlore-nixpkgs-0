From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Fri, 27 Feb 2026 15:10:16 +0000
Message-ID: <494791.c3973455940@nixpkgs.nixlore.dev>
In-Reply-To: <494791@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#issuecomment-3973455940
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works: https://download-cdn.jetbrains.com/idea/ideaIC-2025.2.3.tar.gz
this doesn't: https://download-cdn.jetbrains.com/idea/ideaIC-2025.2.3.aarch64.tar.gz

this works: https://www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
this doesn't: https://repo.maven.apache.org/maven2/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom

this works: https://www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.zip
this doesn't: https://www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.tar.gz

I don't know what to do with this information

but I could just disable both the checks and tests on all platforms, or at least on `*-darwin` and `aarch64-*`
