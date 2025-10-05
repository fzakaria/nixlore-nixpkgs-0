From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] go_1_25: init at 1.25.1
Date: Sun, 05 Oct 2025 15:50:58 +0000
Message-ID: <448882.c3369144854@nixpkgs.nixlore.dev>
In-Reply-To: <448882@nixpkgs.nixlore.dev>
References: <448882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448882#issuecomment-3369144854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-vet failure is expected: the check [failed on master](https://github.com/NixOS/nixpkgs/actions/runs/16156832082/job/45600928009?pr=420392) as well.

The cherry-pick failure is expected too due to the nixfmt 1.0.0 treewide.
