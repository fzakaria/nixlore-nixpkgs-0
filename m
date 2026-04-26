From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzdata: 2026.1 -> 2026.2
Date: Sun, 26 Apr 2026 08:11:40 +0000
Message-ID: <513207.r4176698905@nixpkgs.nixlore.dev>
In-Reply-To: <513207@nixpkgs.nixlore.dev>
References: <513207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513207#pullrequestreview-4176698905
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.tzdata` build on `x86_64-linux`
- Verified that a bunch of reverse dependencies build on `x86_64-linux`:
  - `python3{13,14}Packages.arrow`
  - `python3{13,14}Packages.django`
  - `python3{13,14}Packages.faker`
  - `python3{13,14}Packages.hypothesis`
  - `python3{13,14}Packages.pandas`
  - `python3{13,14}Packages.protobuf`
  - `python3{13,14}Packages.pytz`

Reviewed-by: thunze <thunze@users.noreply.github.com>
