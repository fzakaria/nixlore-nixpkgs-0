From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.62.1 -> 1.63.0
Date: Tue, 15 Sep 2026 19:04:26 +0000
Message-ID: <563645.c5686471422@nixpkgs.nixlore.dev>
In-Reply-To: <563645@nixpkgs.nixlore.dev>
References: <563645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563645#issuecomment-5686471422
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the mcp package, the update script ran manually didn't update any python files.

```
𑁱 ./pkgs/development/web/playwright/update.sh
update-source-version: New version same as old version, nothing to do.
update-source-version: New version same as old version, nothing to do.

warning: 32 out of 698 packages (4.6%) are missing 'resolved' URLs and will not be cached.
warning: Packages without 'resolved' URLs:
warning:   - packages/playwright-firefox
warning:   - packages/html-reporter
warning:   - playwright-webkit
warning:   - @playwright/browser-chromium
warning:   - packages/recorder
warning:   - packages/playwright-test
warning:   - @playwright/dashboard
warning:   - packages/playwright-browser-firefox
warning:   - packages/playwright-webkit
warning:   - @playwright/client
warning:   ... and 22 more
```
