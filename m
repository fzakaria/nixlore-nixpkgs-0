From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniz: 3.0.2 -> 3.1.0
Date: Thu, 09 Oct 2025 12:08:15 +0000
Message-ID: <450072.r3318649667@nixpkgs.nixlore.dev>
In-Reply-To: <450072@nixpkgs.nixlore.dev>
References: <450072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450072#pullrequestreview-3318649667
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

shader-slang builds fine, thx! edgetx is failing because it is actually using a vendored miniz instead of the nixpkgs one, so that is unrelated to this PR.

miniz pkg-config test is failing, but that is also unrelated; I'll merge this to unblock miniz dependants and we can look into that separately

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
