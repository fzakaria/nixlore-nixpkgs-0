From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: don't build with gtk3 by default
Date: Sun, 14 Dec 2025 15:21:53 +0000
Message-ID: <459808.c3651471105@nixpkgs.nixlore.dev>
In-Reply-To: <459808@nixpkgs.nixlore.dev>
References: <459808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459808#issuecomment-3651471105
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is _weird_, but shouldn't be caused by this PR. The small log excerpt you posted does not list gst at all, and CI is green suggesting no eval failures.

Okay, it looks like a local issue. However I tried on another machine and this PR triggers 4746 rebuilds on x86_64 Linux... so I canceled the build because it would take a long time.
