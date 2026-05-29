From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: fix ZFS tests
Date: Fri, 29 May 2026 18:05:46 +0000
Message-ID: <525613.c4578309495@nixpkgs.nixlore.dev>
In-Reply-To: <525613@nixpkgs.nixlore.dev>
References: <525613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525613#issuecomment-4578309495
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree that exporting is more in line with what real users will need to do. (Though there has been some discussion in another PR around auto-exporting during installer shutdown.)

But for tests this is a simple fix for now. We can always revisit later.
