From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: add shell completions
Date: Mon, 08 Sep 2025 05:23:25 +0000
Message-ID: <441089.c3264653030@nixpkgs.nixlore.dev>
In-Reply-To: <441089@nixpkgs.nixlore.dev>
References: <441089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441089#issuecomment-3264653030
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on completion generation: Taplo panics on Darwin (https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17540131144/job/49810307621#step:6:990), so better add `!stdenv.hostPlatform.isDarwin` to the condition
