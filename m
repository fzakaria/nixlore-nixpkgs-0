From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: does not detect discrete gpu
Date: Fri, 27 Feb 2026 14:10:02 +0000
Message-ID: <494812.c3973158016@nixpkgs.nixlore.dev>
In-Reply-To: <494812@nixpkgs.nixlore.dev>
References: <494812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494812#issuecomment-3973158016
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really funny if that issue that I had for more than a year which I procastinated filling it as an issue was recently solved in 62.0. Maybe all it needs now is a package update request to 62.

From the release notes:
> fix: Detect GPUs categorized as Display controller by @forgotthepen in https://github.com/bottlesdevs/Bottles/pull/4329
>> Description
>> This is a small change/fix which allows (older) GPUs categorized as Display controller to be detected and used.
>> I had an old laptop with a hybrid Intel/AMD GPUs, but the AMD one was not detected.

Oh I didn't noticed this tagged the contributor:// That was accidental (and if you see this, thanks for the fix!)
