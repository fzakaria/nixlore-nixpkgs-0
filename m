From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Tue, 11 Aug 2026 01:41:08 +0000
Message-ID: <550500.c5248064447@nixpkgs.nixlore.dev>
In-Reply-To: <550500@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#issuecomment-5248064447
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this might've broken ci at https://github.com/NixOS/nixpkgs/actions/runs/31449392114/job/93651573728 for #551327? not sure. or maybe it's a branch thing where we need to wait for periodic merges so that the script on the base branch is correct because staging doesn't have these commits yet? if it's just "be patient" that's fine, just wanted to mention it here in case it was a genuine issue.
