From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: Make kernel builder a fixed-point helper
Date: Thu, 18 Dec 2025 09:32:54 +0000
Message-ID: <471118.c3669332128@nixpkgs.nixlore.dev>
In-Reply-To: <471118@nixpkgs.nixlore.dev>
References: <471118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471118#issuecomment-3669332128
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Is it closed by accident?

The requested fix was simple, just keep the outer `lib.makeOverridable` and reformat. We could pass the attributes in subsequent PRs.

It is also okay if you want to do it all at once.
