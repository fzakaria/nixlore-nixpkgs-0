From: "MrAbhi19" <MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: 8.3.703 -> 8.3.709
Date: Tue, 01 Dec 2026 05:18:51 +0000
Message-ID: <594606.c7301640092@nixpkgs.nixlore.dev>
In-Reply-To: <594606@nixpkgs.nixlore.dev>
References: <594606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594606#issuecomment-7301640092
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @gonsolo , quick question on this `magic-vlsi` bump (8.3.703 → 8.3.709).

Magic itself builds fine, but librelane is failing in nixpkgs-review and I don't think it's actually a magic problem — looks like it's failing earlier on a ciel dependency check:
```
click<8.5,>=8 not satisfied by version 8.5.1
```
So we haven't been able to actually test librelane against the new magic yet. Wanted to check with you: is this ciel/click thing a known issue, and what's the best way to verify librelane works with 8.3.709?
