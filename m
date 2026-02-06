From: "adaliszk" <adaliszk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Fri, 06 Feb 2026 15:59:14 +0000
Message-ID: <485812.c3861199696@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3861199696
X-GitHub-Login: adaliszk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is strong demand for JBR 25 in the meantime, we could consider providing it as a separate package.

Hytale modding requires JDK 25, and JBR adds advanced class redefinition that is extremely useful for Hot Swapping code during development. I guess that is just one fairly popular thing right now, but if 2026.1 releases in a few weeks, then it's not that urgent for sure.
