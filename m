From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Wed, 15 Apr 2026 21:43:23 +0000
Message-ID: <510425.c4255777459@nixpkgs.nixlore.dev>
In-Reply-To: <510425@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#issuecomment-4255777459
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expected [this failure](https://github.com/NixOS/nixpkgs/actions/runs/24479720888/job/71541095255?pr=510425#step:6:103) but I have no idea what to do about it, since `symlinkJoin` seems to break when I uncomment `__structuredAttrs = true;`...
