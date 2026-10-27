From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: fix build failure
Date: Tue, 27 Oct 2026 01:27:32 +0000
Message-ID: <576039.c6431439719@nixpkgs.nixlore.dev>
In-Reply-To: <576039@nixpkgs.nixlore.dev>
References: <576039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576039#issuecomment-6431439719
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also note: in this case I believe the change that broke was an indirect change somewhere in a staging branch mega merge. I couldn't easily bisect back through that soup and swapping cmake versions back 1 version didn't fix the problem. It'd be difficult to spot this failure just watching commit history on master.
