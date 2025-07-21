From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Mon, 21 Jul 2025 07:38:14 +0000
Message-ID: <426285.c3095580287@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3095580287
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the [workaround](https://youtrack.jetbrains.com/issue/JBR-5948/Intellij-crash-at-C-libstdc.so.60xd2194-stdcodecvtutf8utf16basechar16tdounshift#focus=Comments-27-11446996.0-0) help? I couldn't yet reproduce this. I would declare this a Jetbrains issue to be open, though chances are this could be solved by updating the used JCEF (and maybe building the CEF binaries from source, they are currently downloaded pre-built and then patched)
