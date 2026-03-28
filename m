From: "frozolotl" <frozolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix segfault when using both HIP and OSL
Date: Sat, 28 Mar 2026 17:36:16 +0000
Message-ID: <504149.c4148491250@nixpkgs.nixlore.dev>
In-Reply-To: <504149@nixpkgs.nixlore.dev>
References: <504149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504149#issuecomment-4148491250
X-GitHub-Login: frozolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears as though this bug swatted itself? The latest master appears to work correctly now.

I think I'm more confused now than I was when submitting this PR, but hey, it's a good kind of confusion.

https://projects.blender.org/blender/blender/pulls/156456#issuecomment-1888351

EDIT: even https://github.com/NixOS/nixpkgs/pull/502842 works now?! I'm certain I had that issue happen on those exact commits. @amarshall too. It's weird.
The segfault does still happen on 5fab99fdcf78ff3caea11e77c60c42ef0cfa535a though. So it's not like I just can't reproduce it anymore.

@amarshall can you check whether your results are the same as mine?
