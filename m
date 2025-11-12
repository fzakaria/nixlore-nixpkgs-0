From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 20:24:23 +0000
Message-ID: <460919.c3523764646@nixpkgs.nixlore.dev>
In-Reply-To: <460919@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#issuecomment-3523764646
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know what the issue is with nixpkgs-review-gha? [magnetophon/nixpkgs-review-gha/actions/runs/19300613888](https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/19300613888)
> 
> ```
> ### `x86_64-linux`
> :white_check_mark: *No rebuilds*
> jq: error: Could not open file /home/runner/.cache/nixpkgs-review/pr-460919/report.json: No such file or directory
> Error: Process completed with exit code 2.
> ```

From some reason CI has stalled. For PRs like that don't waste your resources on nixpkgs-review - you don't need that report to know what are the consequences of such simple PRs.
