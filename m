From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad-gooey: apply upstream PR to fix build
Date: Sat, 13 Sep 2025 13:35:03 +0000
Message-ID: <442570.r3220767016@nixpkgs.nixlore.dev>
In-Reply-To: <442570@nixpkgs.nixlore.dev>
References: <442570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442570#pullrequestreview-3220767016
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't need to modify the patch itself then it's better to use `fetchpatch2` instead of vendoring the patch here.
