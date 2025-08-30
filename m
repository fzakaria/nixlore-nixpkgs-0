From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix meta shadowing
Date: Sat, 30 Aug 2025 19:41:03 +0000
Message-ID: <438707.c3239503227@nixpkgs.nixlore.dev>
In-Reply-To: <438707@nixpkgs.nixlore.dev>
References: <438707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438707#issuecomment-3239503227
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of those are using `buildVimPlugin`, I have another Pr i'm creating for moving those to `non-generated`. I'll try and clean up the others that are redefining `meta` in `overrides` I'll draft https://github.com/NixOS/nixpkgs/pull/438708 real quick and switch back to finishing the meta task.
