From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Tue, 12 Aug 2025 18:11:33 +0000
Message-ID: <431206.c3180458610@nixpkgs.nixlore.dev>
In-Reply-To: <431206@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#issuecomment-3180458610
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, updated this PR. We can't do netgen yet, that does still segfault. However, we can add `gmsh` instead, that seems to be in a decent state of maintenance in nixpkgs and should at least alleviate some of the requirements: We now do have a mesher. smesh is still there, but mpi can be removed aiui.
