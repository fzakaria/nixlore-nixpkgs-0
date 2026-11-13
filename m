From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 13 Nov 2026 13:20:29 +0000
Message-ID: <571984.r5891700546@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#pullrequestreview-5891700546
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Another review looks good: https://github.com/corngood/nixpkgs-review-gha/actions/runs/43351610927

Thanks for all the work on this!

If we wanted to make sure cross keeps working, the only way I'm aware of is to add it to release-cross.nix.  There's a pretty limited set of stuff in there at the moment, so I don't know if that would be overkill.  @jmbaur maybe something to think about based on how you use the cross builds and how likely they are to get broken.

Reviewed-by: corngood <corngood@users.noreply.github.com>
