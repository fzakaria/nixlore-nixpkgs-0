From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: set "merge-bot eligible" label
Date: Sun, 12 Oct 2025 14:04:27 +0000
Message-ID: <451312.c3394493137@nixpkgs.nixlore.dev>
In-Reply-To: <451312@nixpkgs.nixlore.dev>
References: <451312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451312#issuecomment-3394493137
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The label will be unset 90 days after the last CI run, because the artifacts will expire at this stage and we can't determine whether there are any eligible maintainers for merge. Every maintainer can re-trigger CI by closing and re-opening the PR.

Will there be a useful error message if someone tries to use the merge bot after 90 days?
