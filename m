From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: use only the system CA store
Date: Tue, 27 Oct 2026 07:43:48 +0000
Message-ID: <576558.c6436461846@nixpkgs.nixlore.dev>
In-Reply-To: <576558@nixpkgs.nixlore.dev>
References: <576558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576558#issuecomment-6436461846
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bengsparks I'd like to merge this. I think vendored ca root stores in individual packages are a bigger risk to users here, since they are slow to update (I'm still merging PRs currently, long after our cacerts update reached all channels).

WDYT?
