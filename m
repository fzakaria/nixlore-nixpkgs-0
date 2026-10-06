From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Tue, 06 Oct 2026 15:05:51 +0000
Message-ID: <557626.c6019170322@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-6019170322
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in my edits to my previous message regarding the failure of both minecraft and vicinae, I use GraalVM as the JVM for my minecraft. Switching to OpenJDK 17 resolved the issue.

However after setting the instance to use OpenJDK, returning it back to use GraalVM also magically works (how?).
