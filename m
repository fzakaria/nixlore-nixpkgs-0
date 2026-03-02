From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix evaluation in cross
Date: Mon, 02 Mar 2026 01:52:15 +0000
Message-ID: <494233.r3873737140@nixpkgs.nixlore.dev>
In-Reply-To: <494233@nixpkgs.nixlore.dev>
References: <494233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494233#pullrequestreview-3873737140
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

sure, this fixes eval, and once the latent gitConfig/gitConfigFile issue is addressed it seems to fix the build for the test as well.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
