From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Wed, 05 Aug 2026 00:40:40 +0000
Message-ID: <549344.r4860048794@nixpkgs.nixlore.dev>
In-Reply-To: <549344@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344#pullrequestreview-4860048794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should have the `python3Packages.` prefix.
I suggest we have a commit adding the new hook and then a treewide replacing pyprojectVersionPatchHook with the new hook.
