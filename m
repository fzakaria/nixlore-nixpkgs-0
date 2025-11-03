From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.sdk: Seperate fetch & splat to try and fix Darwin
Date: Mon, 03 Nov 2025 11:02:32 +0000
Message-ID: <457306.c3479960973@nixpkgs.nixlore.dev>
In-Reply-To: <457306@nixpkgs.nixlore.dev>
References: <457306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457306#issuecomment-3479960973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > CC @NixOS/nixpkgs-ci https://github.com/NixOS/nixpkgs/actions/runs/19016272294/job/54304565048?pr=457306
> 
> Looks like `listWorkflowRuns(/* ... */).data.workflow_runs[0].id` evaluated to `undefined.id`.

Ah, I remember now. This is an expected failure after #457527. It only happens when the PR was last pushed to before that PR - and then undrafted afterwards. This is what happened here.

Close+re-open will fix this.
