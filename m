From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: use builtins.filterAttrs when available
Date: Fri, 20 Mar 2026 12:11:43 +0000
Message-ID: <498999.c4097587921@nixpkgs.nixlore.dev>
In-Reply-To: <498999@nixpkgs.nixlore.dev>
References: <498999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498999#issuecomment-4097587921
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern here is silent governance shift.

This PR creates a precedent. nixpkgs will accommodate Determinate builtins as they appear, as long as they wrap it in or. That's a quiet policy shift. Future PRs will just point to this one. 

What about lix or snix builtins? Will we also add or statements if they start shipping their own?

Still this PR is valuable for people using determinate nix.

So I am a bit divided here. Both could work.
Mostly the unclear governance stands out.
