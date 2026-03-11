From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 11 Mar 2026 16:55:26 +0000
Message-ID: <494583.c4040656110@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4040656110
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started the review on GH Actions (https://github.com/limwa/nixpkgs-review-gha/actions/runs/22963998845), including the NixOS tests. It appears that just now OfBorg returned an error for aarch64-linux (https://logs.ofborg.org/?key=nixos/nixpkgs.494583&attempt_id=50f3b5af-ca8a-40f7-9e98-22620f92931d).

EDIT: GitHub's aarch64-linux runners don't support KVM, so no luck with the tests :/
