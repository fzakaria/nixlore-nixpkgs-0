From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.7.1 -> 5.8.0
Date: Wed, 25 Nov 2026 12:28:54 +0000
Message-ID: <592442.c7162430906@nixpkgs.nixlore.dev>
In-Reply-To: <592442@nixpkgs.nixlore.dev>
References: <592442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592442#issuecomment-7162430906
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wait. Reviewing this rn, will update this comment.

Edit: Transitive failures on aarch64 are caused by a compilation issue in containerd (something about an assembly symbol not recognized), while on darwin the failures are specific to the packages thaat fail. I think this can be merged, I'll probably make a fixing PR for containerd.
