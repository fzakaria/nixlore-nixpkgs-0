From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.lamdera: 1.3.2 -> 1.4.0
Date: Sat, 28 Feb 2026 11:13:21 +0000
Message-ID: <483699.r3870378911@nixpkgs.nixlore.dev>
In-Reply-To: <483699@nixpkgs.nixlore.dev>
References: <483699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483699#pullrequestreview-3870378911
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, and sorry for the delayed review.

The lamdera tool is now open source (BSD-3-Clause), so we should update the license field of the derivation.

Ideally, we should even switch to a source-based derivation (see https://github.com/lamdera/compiler/issues/36 and the branch referenced there for a stub), but this is not a requirement for merging the update.
