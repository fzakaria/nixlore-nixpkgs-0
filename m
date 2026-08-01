From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: test installed binaries
Date: Sat, 01 Aug 2026 05:05:58 +0000
Message-ID: <547963.c5149913676@nixpkgs.nixlore.dev>
In-Reply-To: <547963@nixpkgs.nixlore.dev>
References: <547963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547963#issuecomment-5149913676
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Actually nevermind, I think the file not found error can be reproduced and it does not affect the result of the test run. Probably a red herring.

You said that you have access to infra builders. Would it be possible to extract .ips reports for failed `man` calls the next time the package fails to build due to the test suite segfaults? I suspect we may find some clue there.
