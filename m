From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] p2pool: 4.4 -> 4.9
Date: Wed, 23 Jul 2025 13:40:08 +0000
Message-ID: <427339.c3108563384@nixpkgs.nixlore.dev>
In-Reply-To: <427339@nixpkgs.nixlore.dev>
References: <427339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427339#issuecomment-3108563384
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is this:

```
 error: creating symlink '/build/tmp.6bDyXs3SdV/gcroots/profiles' -> '/build/tmp.6bDyXs3SdV/profiles': File exists
```

Known error, re-triggering the CI run helps - I just did that.

Should hopefully be fixed when we update Nix in CI again.
