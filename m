From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding beets requires a `packageOverrides` argument to `python3.override` for `pyrate-limiter`
Date: Wed, 25 Feb 2026 18:25:20 +0000
Message-ID: <493689.c3961166682@nixpkgs.nixlore.dev>
In-Reply-To: <493689@nixpkgs.nixlore.dev>
References: <493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3961166682
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emenel please verify that I indeed correctly diagnosed the issue. Now I updated the draft PR https://github.com/NixOS/nixpkgs/pull/488256 to make beets not use this override. Now it at least evaluates.
