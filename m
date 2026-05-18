From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.31.4 -> 0.32.0
Date: Mon, 18 May 2026 22:54:37 +0000
Message-ID: <519843.c4482951163@nixpkgs.nixlore.dev>
In-Reply-To: <519843@nixpkgs.nixlore.dev>
References: <519843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519843#issuecomment-4482951163
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The python package changes should be separate commits.

Well, I'm not sure to agree. Those commits are untangled as both python packages have `inherit (rerun) version`. In this sense, they are not atomic.
Would you still prefer to have them separated?
