From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: fix bazelDeps hash
Date: Sat, 03 Jan 2026 19:26:37 +0000
Message-ID: <475668.r3624523888@nixpkgs.nixlore.dev>
In-Reply-To: <475668@nixpkgs.nixlore.dev>
References: <475668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475668#pullrequestreview-3624523888
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to track this hash getting out of date, looks like it might even be from previous bazel version which may explain significant diff in contents

Other platforms need fixing too but don't mind it being separate PRs, especially with slower darwin CI checks

Reviewed-by: boltzmannrain <boltzmannrain@users.noreply.github.com>
