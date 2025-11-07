From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove "with lib" from all Prometheus exporters
Date: Fri, 07 Nov 2025 09:57:26 +0000
Message-ID: <453188.c3501595621@nixpkgs.nixlore.dev>
In-Reply-To: <453188@nixpkgs.nixlore.dev>
References: <453188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453188#issuecomment-3501595621
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flandweber That's a fair point. It has been discussed previously and in essence it's a nice pattern but can lead to bad performance at eval time https://github.com/NixOS/nixpkgs/issues/371862 and https://github.com/NixOS/nixpkgs/issues/208242. A counter argument to this PR would be https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-3432462111. That being said, the argument that new modules get created with the bad pattern makes this PR still worthwhile to me. It's not a big of a change IMO.
