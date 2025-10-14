From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcc: fix build with cmake4
Date: Tue, 14 Oct 2025 18:09:14 +0000
Message-ID: <451936.r3336890071@nixpkgs.nixlore.dev>
In-Reply-To: <451936@nixpkgs.nixlore.dev>
References: <451936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451936#pullrequestreview-3336890071
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patches seem to work. However, 0.6.1 is ancient, and while the tests still build, the fact we have half-changed and potentially mismatched build scripts makes me feel uneasy.

Maybe the better approach would be a bump to `-unstable` here? But approving, this does build and the tests should not have an impact on final build output.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
