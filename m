From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: Do not move the JDK `release` file to `share/`
Date: Sat, 06 Dec 2025 16:11:45 +0000
Message-ID: <468293.c3620641039@nixpkgs.nixlore.dev>
In-Reply-To: <468293@nixpkgs.nixlore.dev>
References: <468293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468293#issuecomment-3620641039
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is JAVA_HOME then even correct? That's the equivalent of seeing it to /usr/local or /

Sorry, my English isn’t very good. Please correct me if I’m misunderstanding.

Some tools, such as eclipse.jdt.ls (the Java language server), require the release file to be present in the JDK directory in order to detect the JDK correctly.
JAVA_HOME refers to the JDK installation directory itself, not the parent directory containing the JDK. Would it be more accurate to write `JDK` instead of `$JAVA_HOME` in that comment?
