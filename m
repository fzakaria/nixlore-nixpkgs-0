From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretalx: mark vulnerable
Date: Sat, 18 Apr 2026 21:01:36 +0000
Message-ID: <511054.c4274557143@nixpkgs.nixlore.dev>
In-Reply-To: <511054@nixpkgs.nixlore.dev>
References: <511054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511054#issuecomment-4274557143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just update it instead? I've done that on a fork with previous updates with very little cherry-picks other than changes in the pretalx directory.

Edit: hmmm, with the django 6 update we kinda have a problem as that does not exist on 25.11 at all. shame.

Edit2: Does backporting the previous updates and then applying the patches help?
