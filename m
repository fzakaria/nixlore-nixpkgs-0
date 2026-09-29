From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.12.0 -> 0.13.0
Date: Tue, 29 Sep 2026 09:47:26 +0000
Message-ID: <565894.c5887752282@nixpkgs.nixlore.dev>
In-Reply-To: <565894@nixpkgs.nixlore.dev>
References: <565894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565894#issuecomment-5887752282
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly, the only thing you usually gain with such a setting is slightly smaller code, as the fallback function doesn't get compiled in.
