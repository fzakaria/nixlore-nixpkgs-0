From: "squishykid" <squishykid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 11:48:16 +0000
Message-ID: <490977.c3908044614@nixpkgs.nixlore.dev>
In-Reply-To: <490977@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977#issuecomment-3908044614
X-GitHub-Login: squishykid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package is depending on #480465, which is not available in the default branch. How should I handle this PR in such situation?

You can use the `postPatch` from here:

https://github.com/NixOS/nixpkgs/pull/490989/changes#diff-5ee9de3216615b3d362449356da8f52a2481d4ba5dd0cb618c1cb5d607b02daaR19

Feel free to pull my changes as you see fit. Then I will add myself as another maintainer in a follow-up PR.
