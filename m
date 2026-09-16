From: "someonewithpc" <someonewithpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: 4.22.4 -> 4.22.5
Date: Wed, 16 Sep 2026 10:19:51 +0000
Message-ID: <561695.c5695887834@nixpkgs.nixlore.dev>
In-Reply-To: <561695@nixpkgs.nixlore.dev>
References: <561695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561695#issuecomment-5695887834
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 4.22.5 and dropped both patches (the 32-bit VkImage fix and the munmap() fix are both in the release). Verified gtk4 itself builds on x86_64-linux.

I haven't been able to re-verify the crash fix yet: getting 4.22.5 onto my desktop means rebuilding most of the system against staging, which takes a while. I'll report back once that's done and I've had it running for a bit.
