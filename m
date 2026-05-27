From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: fix darwin build for 140.x
Date: Wed, 27 May 2026 09:49:18 +0000
Message-ID: <524663.c4553419394@nixpkgs.nixlore.dev>
In-Reply-To: <524663@nixpkgs.nixlore.dev>
References: <524663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524663#issuecomment-4553419394
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually avoid conditional patch application across platforms which is why I consciously avoided a Darwin gate. 

I'm not sure this change affects **runtime** but I'm not an expert in the profiler intricacies. I can take another look later this week to confirm.
