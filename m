From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ci/eval,release}: migrate supported systems to `top-level`
Date: Sat, 28 Feb 2026 00:20:29 +0000
Message-ID: <492103.r3869681368@nixpkgs.nixlore.dev>
In-Reply-To: <492103@nixpkgs.nixlore.dev>
References: <492103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492103#pullrequestreview-3869681368
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

(This PR doesn't change `ci/github-script/prepare.js` to use the new file, but that doesn't matter because the `ci/supportedSystems.json` file still exists, and changing prepare.js to use `pkgs/top-level/release-supported-systems.json` in the follow-up PR will work because both files will exist on the follow-up PR's base branch once this is merged).

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
