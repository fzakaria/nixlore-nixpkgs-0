From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: change download source to github releases
Date: Tue, 22 Sep 2026 06:39:20 +0000
Message-ID: <565201.c5772244960@nixpkgs.nixlore.dev>
In-Reply-To: <565201@nixpkgs.nixlore.dev>
References: <565201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565201#issuecomment-5772244960
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The artifact hashes are unchanged, so this does not appear to change the packaged binaries.

Could you provide some justification for treating `Rodert/wechat-linux-versions` as a trusted long-term mirror for nixpkgs?

While the pinned SHA-256 protects artifact integrity, it does not by itself establish provenance from Tencent. I understand that this limitation also applies to the Wayback Machine, but the proposed mirror introduces a new trust dependency on a relatively new third-party project.
