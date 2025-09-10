From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] Superfluous definition of CMAKE_BUILD_TYPE
Date: Wed, 10 Sep 2025 20:05:18 +0000
Message-ID: <427019.c3276343547@nixpkgs.nixlore.dev>
In-Reply-To: <427019@nixpkgs.nixlore.dev>
References: <427019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427019#issuecomment-3276343547
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emily said in https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3271780469:

> I’m also dropping the hook.

So the part in https://github.com/NixOS/nixpkgs/issues/427019#issue-3246708067 setting the build type as part of the hook might not be applicable anymore at all. cc @emilazy what will happen to this after you are done over there? Will setting the cmake build type as part of cmake flags be the new API? Would that be explicit, or appended to the flags in nix? I would appreciate some insight here before this list is cleaned up in earnest.
