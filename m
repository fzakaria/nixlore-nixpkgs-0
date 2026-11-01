From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 3.25.1 -> 3.26.0
Date: Sun, 01 Nov 2026 21:54:23 +0000
Message-ID: <581508.r5730453547@nixpkgs.nixlore.dev>
In-Reply-To: <581508@nixpkgs.nixlore.dev>
References: <581508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581508#pullrequestreview-5730453547
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. source and vendorHash check out for v3.26.0, builds on x86_64-linux and versionCheckHook reports 3.26.0. ran vale on a markdown file with repeated words and it flagged both (`Vale.Repetition`, exit 1). didn't test `withStyles`.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
