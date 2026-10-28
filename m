From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packages whose upstream repository is gone
Date: Wed, 28 Oct 2026 15:50:35 +0000
Message-ID: <579930.c6473701335@nixpkgs.nixlore.dev>
In-Reply-To: <579930@nixpkgs.nixlore.dev>
References: <579930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579930#issuecomment-6473701335
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still a poor situation even if they are dependencies, should probably mark the packages with `meta.problems = [ "deprecated" ];` if their dependencies no longer exist
