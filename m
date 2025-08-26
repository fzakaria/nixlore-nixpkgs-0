From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox-{beta,devedition}-unwrapped: 142.0b9 -> 143.0b2 (+ nss_latest: 3.114 -> 3.115, nss_3_114: init)
Date: Tue, 26 Aug 2025 16:10:29 +0000
Message-ID: <435623.c3224846182@nixpkgs.nixlore.dev>
In-Reply-To: <435623@nixpkgs.nixlore.dev>
References: <435623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435623#issuecomment-3224846182
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error message:
```
/private/tmp/nix-build-firefox-devedition-unwrapped-143.0b2.drv-0/firefox-143.0/ipc/chromium/src/chrome/common/ipc_channel_mach.cc:10:10: fatal error: 'sys/fileport.h' file not found
   10 | #include <sys/fileport.h>
      |          ^~~~~~~~~~~~~~~~
```
Relevant FF commit: https://github.com/mozilla-firefox/firefox/commit/7d83a4388b47e1473f06a8f5285f7bbe5ebfa343
And Bugzilla: https://bugzilla.mozilla.org/show_bug.cgi?id=901050

From a cursory web search, this looks like a standard Darwin header. I don't know what to do with this.
