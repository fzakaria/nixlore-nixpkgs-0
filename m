From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty
Date: Mon, 22 Sep 2025 20:46:35 +0000
Message-ID: <445326.c3321436922@nixpkgs.nixlore.dev>
In-Reply-To: <445326@nixpkgs.nixlore.dev>
References: <445326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445326#issuecomment-3321436922
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there's an upstream bug related to large embeds and the number of cores/threads on your system. I don't think that we've decided exactly what to do about it yet.
