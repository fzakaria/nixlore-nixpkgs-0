From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scanf %mc off-by-one heap buffer overflow
Date: Fri, 01 May 2026 12:41:57 +0000
Message-ID: <512409.c4359312268@nixpkgs.nixlore.dev>
In-Reply-To: <512409@nixpkgs.nixlore.dev>
References: <512409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512409#issuecomment-4359312268
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At today's master in glibc there's no patch for it https://sourceware.org/git/?p=glibc.git;a=shortlog;h=ef2e5453b166b9339fd92b685c10312b423be7eb

Pending patch in https://patchwork.sourceware.org/project/glibc/patch/20260319174311.972443-1-marocketbd@gmail.com/.

According to https://sourceware.org/bugzilla/show_bug.cgi?id=34008#c1 the issue is expected to not be widespread at all (you'd need to be able to influence the format specifiers in scanf in addition to user-controlled input data).

Not actionable for the time being.
