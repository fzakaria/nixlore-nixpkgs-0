From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-26.05] cmake: 4.1.2 -> 4.1.6
Date: Fri, 03 Jul 2026 19:09:59 +0000
Message-ID: <537976.c4878834425@nixpkgs.nixlore.dev>
In-Reply-To: <537976@nixpkgs.nixlore.dev>
References: <537976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537976#issuecomment-4878834425
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, yes good point used the wrong tag here.

I was thinking backporting might be preferable because we could see whether it causes any breakage on master before backporting. But I'm now realizing that doing that would require holding up your PR by an entire staging-next cycle, and I don't think that's desirable, so I'll retarget staging-26.05 here.
