From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: move toPythonApplications from by-name to avoid override weirdness
Date: Sun, 28 Dec 2025 23:09:43 +0000
Message-ID: <473624.c3695122963@nixpkgs.nixlore.dev>
In-Reply-To: <473624@nixpkgs.nixlore.dev>
References: <473624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473624#issuecomment-3695122963
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See reason for https://github.com/NixOS/nixpkgs/commit/8019b2dfe50cc0df0e549cc33d09d6acc868bb3b in #454559 discussion and specifically https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2479168948. This commit allows all arguments to be overriden again
