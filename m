From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Fri, 25 Sep 2026 17:13:15 +0000
Message-ID: <510072.c5836431280@nixpkgs.nixlore.dev>
In-Reply-To: <510072@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#issuecomment-5836431280
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was flagged with `7.unmaintained`, but the package already declares `maintainers = with lib.maintainers; [ shymega ];` in its `meta` block, so the label no longer reflects the current state of the code (it looks like it was applied before that commit and never re-evaluated). Removed the stale label rather than pushing a no-op change.
