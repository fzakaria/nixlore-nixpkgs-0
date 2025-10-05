From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Remove `fakeroot` from `checkInputs`
Date: Sun, 05 Oct 2025 22:10:08 +0000
Message-ID: <446259.r3302561719@nixpkgs.nixlore.dev>
In-Reply-To: <446259@nixpkgs.nixlore.dev>
References: <446259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446259#pullrequestreview-3302561719
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The alternative is to build fakeroot with a libcap that has been stripped of pam, see https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3369359661.

I am however not sure which of the two approaches to prefer, so this one does get my approval.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
