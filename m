From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libredirect: add some missing calls
Date: Sat, 24 Jan 2026 12:18:18 +0000
Message-ID: <472352.c3794546951@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352#issuecomment-3794546951
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm come to think, one issue I see with this is the limited length of socket paths. I can't immediately see a memory-handling problem arising from it, but it looks like what will happen is a socket path that is rewritten into something too long will be silently truncated. Not sure if this is the most desirable behaviour - should perhaps throw an error?
