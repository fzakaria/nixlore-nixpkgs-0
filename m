From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: 1.4.0 -> 1.5.1
Date: Sat, 08 Aug 2026 18:49:50 +0000
Message-ID: <547974.c5227589691@nixpkgs.nixlore.dev>
In-Reply-To: <547974@nixpkgs.nixlore.dev>
References: <547974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547974#issuecomment-5227589691
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin I've rebased the branch and fixed up an issue with image loading. I missed it the first time because Fastmail Desktop has a JS-based fallback if the native library fails to load. The [new PR](https://github.com/NixOS/nixpkgs/pull/550556) should be good to go.
