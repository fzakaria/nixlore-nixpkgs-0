From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{beta,devedition}-unwrapped: 141.0b9 -> 142.0b3
Date: Tue, 29 Jul 2025 17:58:46 +0000
Message-ID: <428458.c3133506066@nixpkgs.nixlore.dev>
In-Reply-To: <428458@nixpkgs.nixlore.dev>
References: <428458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428458#issuecomment-3133506066
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be an easy thing to ask the @NixOS/darwin-core folks to version-bump `apple-sdk_15` instead of patching Firefox again? Maybe this relaxation patch works today, but maybe it stops working in the near future — if the Firefox source includes a requirement like this, shouldn't we expect there to be a reason for that? Some API requirement, or some bug in an older SDK version that's being worked around, or something?
