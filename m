From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Tue, 22 Jul 2025 14:32:00 +0000
Message-ID: <426285.c3103031570@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3103031570
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the [workaround](https://youtrack.jetbrains.com/issue/JBR-5948/Intellij-crash-at-C-libstdc.so.60xd2194-stdcodecvtutf8utf16basechar16tdounshift#focus=Comments-27-11446996.0-0) help?

I didn't try to change the permission of the `chrome-sandbox` but "enable out-of-process JCEF via registry" does not work for me. 

> I didn't remove the cache while checking https://github.com/NixOS/nixpkgs/pull/425529, so it probably segfaults too.

idea-community-bin does not segfault with #425529 even after the `jcef_cache` is removed.
