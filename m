From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Sat, 08 Aug 2026 18:51:15 +0000
Message-ID: <544808.c5227595162@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5227595162
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nekowinston I've rebased the branch and fixed up an issue with image loading. I missed it the first time because Fastmail Desktop has a JS-based fallback if the native library fails to load. The [new PR](https://github.com/NixOS/nixpkgs/pull/550556) should be good to go.
