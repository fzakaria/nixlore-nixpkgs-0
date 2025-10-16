From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use default python3 for kluctl
Date: Thu, 16 Oct 2025 11:26:51 +0000
Message-ID: <452519.c3410417064@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519#issuecomment-3410417064
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked and it seems like kluctl v2.27.0 actually uses Python 3.11 as per https://github.com/kluctl/kluctl/blob/v2.27.0/go.mod#L52, not 3.10.
Either way I still think the version in the kluctl derivation should then be pinned to python311 (which will receive security patches until the end of 2027) instead of latest.
