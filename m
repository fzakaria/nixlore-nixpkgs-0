From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider requiring commit signing for committers
Date: Mon, 27 Apr 2026 01:30:34 +0000
Message-ID: <513832.c4323625701@nixpkgs.nixlore.dev>
In-Reply-To: <513832@nixpkgs.nixlore.dev>
References: <513832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513832#issuecomment-4323625701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. As I said:

> I don’t think we’d ever expect that drive‐by contributors and maintainers all sign their commits

Since we try not to put any critical security‐relevant trust in non‐committer maintainers and their PRs go through review by committers, it’s unlikely we’d have any reason to enforce it for those.

Credential compromise is already possible (and I noted the problems of long‐lived keys), but GitHub API credentials and commit signing credentials serve relatively orthogonal purposes, so the use of both can bolster our general auditing capabilities, as we found during the audit for this incient.
