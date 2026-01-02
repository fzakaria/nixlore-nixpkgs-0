From: "lorinder" <lorinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rawtherapee: Crash on startup
Date: Fri, 02 Jan 2026 13:06:43 +0000
Message-ID: <475835.c3705286205@nixpkgs.nixlore.dev>
In-Reply-To: <475835@nixpkgs.nixlore.dev>
References: <475835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475835#issuecomment-3705286205
X-GitHub-Login: lorinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now confirm that applying the relevant patch from said bug report, <https://raw.githubusercontent.com/digitalcarp/RawTherapee/ded5d0cd297bbb9df8b17a5062de0fa72630c60f/patch/0001-Fix-static-init-order-fiasco-crashes.patch> fixes the problem for me.
