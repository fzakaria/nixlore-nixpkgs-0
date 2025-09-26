From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] albert: 0.27.8 -> 0.28.0
Date: Fri, 26 Sep 2025 06:02:37 +0000
Message-ID: <446228.c3336890856@nixpkgs.nixlore.dev>
In-Reply-To: <446228@nixpkgs.nixlore.dev>
References: <446228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446228#issuecomment-3336890856
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that only the bump in the first commit to 0.28.0 is required to resolve the issue; so the backport could be limited to that version only if required.

Yes, let's only backport this version to fix the issue. There are many breaking changes between `0.27.8` and `0.32.1`, which isn't acceptable [as per the documentation](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
