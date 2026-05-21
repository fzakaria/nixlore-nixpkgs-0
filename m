From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Thu, 21 May 2026 08:36:15 +0000
Message-ID: <520383.c4506311806@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4506311806
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past, we often waited for the next release of Bun, which usually resolved the issue. Perhaps Bun version 1.3.14 addresses the problem. However, it also causes build failures on Darwin, which is why it’s currently in draft state. These types of issues are extremely challenging to debug. Considering the recent push to rewrite Bun entirely in Rust using AI and the stability concerns associated with it, I’m uncertain about the best course of action. Perhaps we should downgrade to version 1.3.12 until the issue is resolved?
