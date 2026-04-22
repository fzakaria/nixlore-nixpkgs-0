From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Wed, 22 Apr 2026 04:50:39 +0000
Message-ID: <485812.c4293566481@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4293566481
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pokon548 Gradle doesn't have an intuitive error for when the Java version isn't supported. From what I've seen, the gradle version animeko uses doesn't support Java 25, so it would need to be patched to use 9.1 or above to test it further.

Sorry for this late response, I am working on commercial project, so time spent on OSS is really limited. 

Looks like newer `animeko` actually [update their `gradle` to `9.2.1`](https://github.com/open-ani/animeko/blob/main/gradle/wrapper/gradle-wrapper.properties), so updating `jetbrains.jdk` should no longer be an issue. As this PR is currently approved, I will consider create a follow-up PR to fix this issue :)
