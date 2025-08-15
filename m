From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 15 Aug 2025 00:53:02 +0000
Message-ID: <433833.c3190307979@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#issuecomment-3190307979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are tests in Lib/test/test_tkinter and Lib/test/tkinterdata that we should probably try to preserve and run.

These are really annoying to get to run, so I'd rather not.

```
> Ran 787 tests in 3.633s
>
> FAILED (failures=106, skipped=1)
```

> There are a couple downstream users in CPython: turtle (and turtledemo) and idlelib (including the IDLE application). I guess we could bundle them into this package, but it probably makes more sense to apply the same trick to those as separate module packages. They’re both used a fair amount in education, I think, so it would be best to keep them available unless they’re onerous to package.

They are importable with standard python that has tkinter in its python path. At least turtle crashes without tkinter.
