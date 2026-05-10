From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 16:03:02 +0000
Message-ID: <518611.c4415720876@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#issuecomment-4415720876
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those people should include llvmpipeHook in their build inputs, or possibly source it directly. That explicitly forces software rendering. 

@phaer please take a look. This pr basically reverts fix that made playwright webkit work out of the box in envs such as github actions.
