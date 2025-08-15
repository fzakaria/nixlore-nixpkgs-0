From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.8 -> 4.22.3
Date: Fri, 15 Aug 2025 11:57:30 +0000
Message-ID: <433796.c3191344607@nixpkgs.nixlore.dev>
In-Reply-To: <433796@nixpkgs.nixlore.dev>
References: <433796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433796#issuecomment-3191344607
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its forced private in https://gitlab.com/samba-team/samba/-/blob/7b5cc7d37f11347a606a4a9fe7f44ae43193318d/buildtools/wafsamba/wafsamba.py#L185

The reason is this commit: https://gitlab.com/samba-team/samba/-/commit/096d3807b058
