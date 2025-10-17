From: "nagapraneethk" <nagapraneethk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 19:33:24 +0000
Message-ID: <452990.c3416844245@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#issuecomment-3416844245
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I've replaced `dontCheckRuntimeDeps` with `fetchpatch` as requested.

**Changes:**
- Removed `dontCheckRuntimeDeps = true`  
- Added `fetchpatch` to pull changes from my upstream PR: CompassSecurity/conkeyscan#3
- Updated `dependencies` to use `fake-useragent`
- Tested: ✅ builds successfully on aarch64-darwin, patch applies cleanly

The patch pulls from my fork until CompassSecurity/conkeyscan#3 is merged and released. Once that happens, this patch can be removed and the version bumped.

Ready for re-review!
