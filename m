From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.25 -> 0.6.26-unstable-2026-03-01
Date: Mon, 02 Mar 2026 16:21:05 +0000
Message-ID: <494140.c3985385417@nixpkgs.nixlore.dev>
In-Reply-To: <494140@nixpkgs.nixlore.dev>
References: <494140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494140#issuecomment-3985385417
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue is caused by calibre-web flask_limiter dependency bump, reverting to older version probably wont work either

https://github.com/NixOS/nixpkgs/commit/e7cf6090aaa4ee182c2bfc54d8d9d5ef653715a8 was in staging (now in master) is the the root cause
