From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-signal: 26.10 -> 26.11, modernize; libsignal-ffi: 0.105.0 -> 0.106.1
Date: Wed, 18 Nov 2026 21:33:10 +0000
Message-ID: <589341.r5965518852@nixpkgs.nixlore.dev>
In-Reply-To: <589341@nixpkgs.nixlore.dev>
References: <589341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589341#pullrequestreview-5965518852
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for all of the work you've done and for accepting my feedback!

Regarding the `tag`: I'd love to see it automatically being set from the version, but your previous method just didn't cover all the cases.

Regarding `goolm`: I'm definitely for the change to remove the vulnerability warning and if goolm is the new default, we should adapt it too. Can you link me to the source that they want to change it? Maybe we could use something like `lib.versionAtLeast` then.

Hopefully we can change these two things in the update next month.

Have a great day!

Reviewed-by: SchweGELBin <SchweGELBin@users.noreply.github.com>
