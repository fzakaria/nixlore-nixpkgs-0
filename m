From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (H-J)
Date: Mon, 16 Feb 2026 10:49:43 +0000
Message-ID: <490081.r3807919236@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081#pullrequestreview-3807919236
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM ! Thanks for replacing the `HOME = "$TMPDIR";` with a better alternative. I understand that this PR was not to change that, but since you were touching those lines, I believe it was the correct opportunity to fix them the right way.

Reviewed-by: drupol <drupol@users.noreply.github.com>
