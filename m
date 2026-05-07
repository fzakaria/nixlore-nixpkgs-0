From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Thu, 07 May 2026 13:24:03 +0000
Message-ID: <506089.c4397498071@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4397498071
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This heavily leaks memory on my system. Just leaving Discord open for a couple of hours with this enabled, the Python script ends up consuming around ~40 GB of RAM.

I couldn't really replicate this on my side, but I added a fix for what looks like the likely cause. Even aside from the memory issue, this should be the more correct watcher behavior
