From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 28 Mar 2026 12:14:41 +0000
Message-ID: <498040.c4147971867@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4147971867
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update from my side. I realized that we don't strictly need quack+cutedsl _just_ yet for a pure version bump.
That's rather required for more recent flash-attn (FA4, but that will also require a bit more other work) but we're still running on an older version, which also works. 

I'd just go with a patch to drop those reqs for now so it's a bit easier to ship the version update and flash-attn updates can be looked at separately. Will rebuild and confirm.
