From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Mon, 07 Dec 2026 16:40:23 +0000
Message-ID: <597062.c7489037547@nixpkgs.nixlore.dev>
In-Reply-To: <597062@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#issuecomment-7489037547
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares `sage` and `sageWithDoc` both build, tests pass (from my end), and the resulting executable seems to work just fine.  Is there anything else that needs to happen?

(Btw if your local build takes forever to fetch the new files with tons of 4XX errors, cherry-picking the commit from #595915 should speed that up by quite a bit)
