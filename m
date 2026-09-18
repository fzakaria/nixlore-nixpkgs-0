From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.2 -> 1.0.3
Date: Fri, 18 Sep 2026 19:25:08 +0000
Message-ID: <563801.c5735104379@nixpkgs.nixlore.dev>
In-Reply-To: <563801@nixpkgs.nixlore.dev>
References: <563801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563801#issuecomment-5735104379
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that huge memory usage is in the check phase, as you identified before.
