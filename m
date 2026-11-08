From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {php,wordpress}: fix cross compile
Date: Sun, 08 Nov 2026 04:02:18 +0000
Message-ID: <567068.c6717008184@nixpkgs.nixlore.dev>
In-Reply-To: <567068@nixpkgs.nixlore.dev>
References: <567068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567068#issuecomment-6717008184
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really think any of those failures are related (I checked ddtrace against master and it's the same issue) and -j4 --cores 8 was able to chew through this rebuild in less than an hour, so I feel like this is fine to go into master.
