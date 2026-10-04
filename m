From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inngest: use upstream release binaries
Date: Sun, 04 Oct 2026 01:12:59 +0000
Message-ID: <557842.c5975290404@nixpkgs.nixlore.dev>
In-Reply-To: <557842@nixpkgs.nixlore.dev>
References: <557842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557842#issuecomment-5975290404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pnpm dependency set is approximately 1.8 GiB

that is very normal for a mid sized nodejs project.

---

I did not check all the packages you listed there, but I would assume that they are hard to build or use not very standard build systems. But generally nixpkgs wants to build everything from source unless it is really not feasible or not possible. This package is very possible and feasible and it is already build from source, so I am going to decline this PR.
