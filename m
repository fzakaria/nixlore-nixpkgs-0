From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Thu, 29 Jan 2026 05:55:14 +0000
Message-ID: <483705.c3815629711@nixpkgs.nixlore.dev>
In-Reply-To: <483705@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#issuecomment-3815629711
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hii, looks like `v0.92.0` was released while this PR was open. Would you prefer updating this PR to `v0.92.0`, or should I open a follow-up PR after this one merges?

I also tested **v0.92.0** and the build is **still failing on Linux**.

From the logs shared by delafthi, the issue originates in **BoringSSL via `rama-boring-sys`**. The fix would be to **patch it upstream in `rama-tls-boring`**, and then have **codex point to that patched branch**, where this issue no longer occurs.
