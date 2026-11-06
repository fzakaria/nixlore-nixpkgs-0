From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:59:01 +0000
Message-ID: <481455.r5797088239@nixpkgs.nixlore.dev>
In-Reply-To: <481455@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#pullrequestreview-5797088239
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have built the package on `x86_64-linux` but with `doCheck = false;` because of the amount of memory that it used.

Based on some testing of the build and a review of the upstream repo/package-build definitions I have some further comments.
