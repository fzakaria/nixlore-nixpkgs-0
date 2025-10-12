From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.agdarsec: 0.4.1 -> 0.5.0-unstable-2025-08-05
Date: Sun, 12 Oct 2025 14:09:14 +0000
Message-ID: <451024.r3328687423@nixpkgs.nixlore.dev>
In-Reply-To: <451024@nixpkgs.nixlore.dev>
References: <451024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451024#pullrequestreview-3328687423
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Build succeeds, but gives a warning:

```log
———— All done; warnings encountered ————————————————————————
/build/source/src/Text/Parser/Combinators.agda:258.43-51: warning: -W[no]UserWarning
Warning: any was deprecated in v2.3.
Please use Data.Bool.ListAction.any instead.
when scope checking List.any
```

Sounds like something that can be addressed upstream though.

Reviewed-by: phijor <phijor@users.noreply.github.com>
