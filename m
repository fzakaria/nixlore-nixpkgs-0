From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 20:33:02 +0000
Message-ID: <491124.c3910410600@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3910410600
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come it builds fine locally but not on github actions via [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) ?

I'm not sure but does vulkan stuff depend on hardware (gpus)? That might not be available on the action runners. Probably not - I see you have all the vulkan stuff. I'll have a look tomorrow.
