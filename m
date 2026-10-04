From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libunity: drop
Date: Sun, 04 Oct 2026 19:31:04 +0000
Message-ID: <570175.r5407806833@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175#pullrequestreview-5407806833
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

- Looks like it is only used by grsync for [reporting progress](https://sourceforge.net/p/grsync/code/188/tree/trunk/grsync/src/callbacks.c) which should be fine to drop, especially when it is not very widely supported these days.

Good riddance.

Though could you please include the relevant information in the [commit message](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages), rather than just GitHub PR so that it is available outside GitHub and is not lost if we ever to manage to leave it.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
