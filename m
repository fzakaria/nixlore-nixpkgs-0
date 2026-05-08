From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Fri, 08 May 2026 06:14:41 +0000
Message-ID: <514498.c4403933659@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4403933659
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this issue pretty extensively and ended up developing a patch on top of this (which I believe we should be able to upstream) to restore the original speed by periodically flushing grotty's line buffer.

Unless we want to add my patch directly to nixpkgs prior to its acceptance upstream, I'm going to recommend that we merge https://github.com/NixOS/nixpkgs/pull/514839 ASAP and merge this PR + my patch once upstream gives it the go-ahead.

Here is my patch if you would like to review it: 
[unbuffer.patch](https://github.com/user-attachments/files/27508819/unbuffer.patch)
