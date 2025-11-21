From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.5.4 -> 5.0.0
Date: Fri, 21 Nov 2025 01:46:01 +0000
Message-ID: <463011.c3560965392@nixpkgs.nixlore.dev>
In-Reply-To: <463011@nixpkgs.nixlore.dev>
References: <463011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463011#issuecomment-3560965392
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, turns out it was an upstream bug. Opened [a PR upstream](https://projects.blender.org/blender/blender/pulls/150321) and vendored the patch here. Tested HIP (RT) can be configured and renders.
