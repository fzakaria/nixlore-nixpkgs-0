From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: add darwin support, 2025.9.558 -> 2025.10.186.0
Date: Mon, 19 Jan 2026 10:18:41 +0000
Message-ID: <481432.c3767544812@nixpkgs.nixlore.dev>
In-Reply-To: <481432@nixpkgs.nixlore.dev>
References: <481432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481432#issuecomment-3767544812
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change made after `nixpkgs-review` was in `passthru.updateScript`(updating the regex to remove the `.0` as discussed in https://github.com/NixOS/nixpkgs/pull/481417). That one was merged recently so I rebased onto master
