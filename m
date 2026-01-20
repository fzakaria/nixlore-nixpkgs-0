From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: Don't run non-reproducible doc urls check
Date: Tue, 20 Jan 2026 19:58:22 +0000
Message-ID: <482052.r3684035793@nixpkgs.nixlore.dev>
In-Reply-To: <482052@nixpkgs.nixlore.dev>
References: <482052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482052#pullrequestreview-3684035793
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR resolves the issues I raised in https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3758071850, thanks @infinisil 

[PR / Build / aarch64-linux: shell, docs](https://github.com/NixOS/nixpkgs/actions/runs/21185156120/job/60937674760?pr=482052) is an **expected failure**. The job is attempting to build `manual-nixpkgs-tests` from the untrusted ci tree, and this PR removes that test.

We can see [Test / PR / Build / aarch64-linux: shell, docs](https://github.com/NixOS/nixpkgs/actions/runs/21185160429/job/60937727654?pr=482052) is successful, as it is using the updated workflow file.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
