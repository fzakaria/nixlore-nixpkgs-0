From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Fri, 23 Jan 2026 12:58:18 +0000
Message-ID: <481205.c3790123921@nixpkgs.nixlore.dev>
In-Reply-To: <481205@nixpkgs.nixlore.dev>
References: <481205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205#issuecomment-3790123921
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/483048

This catches the kernel update backports, had to bypass to merge. Maybe we could check if the PR only touches the `kernels-org.json` file?
