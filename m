From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sun, 15 Feb 2026 01:20:36 +0000
Message-ID: <463615.c3902974556@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3902974556
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Electron seems to be affected too. This broke for me in vscode at the same time... I would find fixing this in chrome-the-browser only a bit unsatisfactory, but obviously better than not fixing it.

I just tested on Debian. This is an upstream issue: installing Chrome from the Google-provided .deb causes the same CJK loading issues. Possibly it's https://issues.chromium.org/issues/392837093, maybe https://issues.chromium.org/issues/41495702, maybe it hasn't yet been reported upstream. Flathub seems to have similar issues too.

We can mitigate this on a per-package basis, as is shown by #490243, but there is not a fix that we can do across all packages. That would require an upstream fix (and plenty of time for it to propagate.)
