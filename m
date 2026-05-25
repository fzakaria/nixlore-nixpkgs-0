From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Mon, 25 May 2026 21:20:53 +0000
Message-ID: <523026.r4358814114@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#pullrequestreview-4358814114
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I fetched the PR onto my own server running into similar issues (noatime zfs), and that made the errors shut up. I am not familiar enough with the code to judge whether this is a good fix, but seeing as it was merged upstream i am hoping it is. Seeing as people run into this on 26.05, we should probably just merge this...

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
