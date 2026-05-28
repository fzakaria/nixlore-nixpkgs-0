From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: also fetch git dependencies in FOD
Date: Thu, 28 May 2026 10:29:51 +0000
Message-ID: <524015.rc3317118271@nixpkgs.nixlore.dev>
In-Reply-To: <524015.rc3316138397@nixpkgs.nixlore.dev>
References: <524015@nixpkgs.nixlore.dev> <524015.rc3316138397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524015#discussion_r3317118271
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/update.sh b/pkgs/by-name/re/repath-studio/update.sh

I can't suggest the change directly in GitHub since the line is not visible in the diff, but this is what I mean:

```shellSession
git --no-pager diff --no-index --no-prefix a/deps.edn b/deps.edn >"$PATCH_CLJ_FILE" || true
```
