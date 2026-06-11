From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makePythonWriter: remove a useless (and incorrect) check
Date: Thu, 11 Jun 2026 12:02:38 +0000
Message-ID: <521741.r4476451213@nixpkgs.nixlore.dev>
In-Reply-To: <521741@nixpkgs.nixlore.dev>
References: <521741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521741#pullrequestreview-4476451213
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me, the comparison was always true anyway, so I cannot really see a functional change. The fact that this forced evaluation and what that may have done is hard for me to fully compute, but it seems that not forcing computation should be a strict speed win.

Reviewed-by: dwt <dwt@users.noreply.github.com>
