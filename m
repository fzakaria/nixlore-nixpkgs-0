From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libredirect: add some missing calls
Date: Wed, 21 Jan 2026 18:23:06 +0000
Message-ID: <472352.c3780361478@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352#issuecomment-3780361478
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle: Thanks for checking! I've amended the affected commits: added `stddef.h`, only define the xattr functions if not `__APPLE__` -- hopefully it works now.
