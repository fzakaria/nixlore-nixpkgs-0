From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 13:48:04 +0000
Message-ID: <500971.c4199445662@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4199445662
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please clarify your request to me or is this only a comment?

Not a blocker

On 7 April 2026 06:59:25 UTC, Jacek Galowicz ***@***.***> wrote:
>@tfc commented on this pull request.
>
>
>
>> +    assert ss(
>+        discover_reachable_paths(
>+            [root / "c", root / "f"], follow_symlinks=True
>+        )
>+    ) == ss(
>+        # fmt: off
>
>Can you please clarify your request to me or is this only a comment?
>
