From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy: fix for justStaticExecutables
Date: Fri, 21 Nov 2025 09:14:24 +0000
Message-ID: <463608.r3491815795@nixpkgs.nixlore.dev>
In-Reply-To: <463608@nixpkgs.nixlore.dev>
References: <463608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463608#pullrequestreview-3491815795
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I prefer this being fixed globally. There is time to get this into a staging cycle for 25.11, so no need to rush a worse version of this fix to master. We'll need to check whether the current staging branch will reach 25.11 or we'll need to backport.

Checked that happy(-lib) only use `version` and `getDataDir`.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
