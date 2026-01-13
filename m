From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: separate pname and version
Date: Tue, 13 Jan 2026 19:41:58 +0000
Message-ID: <479434.r3657613301@nixpkgs.nixlore.dev>
In-Reply-To: <479434@nixpkgs.nixlore.dev>
References: <479434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479434#pullrequestreview-3657613301
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Even though this rebuilds all rPackages, not too many of them are actually being built by hydra IIRC.

(And currently even less, because a dependency of `jasp-desktop` is broken, thus the many dependencies of `jasp-desktop` are not built)

I *think* the rebuild count report is correct, but I am not 100% sure.

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
