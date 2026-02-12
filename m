From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 12 Feb 2026 19:49:57 +0000
Message-ID: <485812.c3893053805@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3893053805
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing on my [last comment](https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3865770397), the issues haven't happened again, but since 2025.2 isn't considered on supporting Java 25 I haven't bothered doing more testing

For the IntelliJ platform it's better to be safe and wait for 2026.1, and if there is demand for JBR 25 it's not a big deal, as it's really easy to make it into a temporary separate package.

edit: I failed to notice that 2025.3 is on stable, I'll be trying JBR 25 with 2025.3.2 (from unstable) and will update the comment if I encounter issues
