From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Sun, 26 Oct 2025 14:50:20 +0000
Message-ID: <443671.c3448603544@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3448603544
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But _somebody_ will have to pick the commits apart to merge it (you, one of us, or anybody else).

* @benaryorg pulled out the `by-name` refactor in PR #455186
* I created a PR with the rest:
  * #455889

(Hopefully I got exactly the difference right after the [PRs merged meanwhile](https://github.com/NixOS/nixpkgs/pull/455186#issuecomment-3447681545): #440224 and #440226)

@djds please have a review whether that new PR still looks right to you.

---

Once that is done, we can close this PR here as well.
