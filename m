From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Fri, 09 Oct 2026 20:00:38 +0000
Message-ID: <569940.c6088301192@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940#issuecomment-6088301192
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Skipped the failing tests, can you try building on other platforms now.
> 
> I tried updating to 1.54 but there are even more tests failing, even for x86-64, seems like upstream is pacing pretty hard. I don't have time to get 1.54 working right now, so if this builds lets ship it and someone else can pick up on the new version if they want.

I wonder if it's worth skipping the check phase entirely, not for this pull request, but for future ones. It seems most of the maintenance burden on this package is bypassing problematic tests. How much practical value does running the tests ourselves bring?
