From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: add patch for CVE-2026-1940
Date: Fri, 27 Mar 2026 13:36:00 +0000
Message-ID: <504097.c4142626032@nixpkgs.nixlore.dev>
In-Reply-To: <504097@nixpkgs.nixlore.dev>
References: <504097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504097#issuecomment-4142626032
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, interesting. I tested this by applying the patch on master (so on 1.26.5). Based on the security advisory I previously assumed 1.26.11 would also be affected, but reading through the release notes for 1.26.11 the fix is indeed included there: https://gstreamer.freedesktop.org/releases/1.26/#1.26.11
So this PR isn't necessary since 1.26.11 already fixed the CVE.
