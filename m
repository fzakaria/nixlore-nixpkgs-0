From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: allow fetchTags without leaveDotGit
Date: Wed, 02 Dec 2026 18:32:22 +0000
Message-ID: <596608.r6156560156@nixpkgs.nixlore.dev>
In-Reply-To: <596608@nixpkgs.nixlore.dev>
References: <596608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596608#pullrequestreview-6156560156
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks good.

The GitHub Actions infra is partially down, and I cannot build the tests with nixpkgs-review-gha.
The change should be good to go if nixpkgs-review is green. (I believe that the newly-added test seems platform-agnostic on all platforms, so we only need one local nixpkgs-review result.)

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
