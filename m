From: "truita" <truita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zine-ssg: init at 0.14.1
Date: Sat, 03 Oct 2026 11:01:02 +0000
Message-ID: <533116.c5968518161@nixpkgs.nixlore.dev>
In-Reply-To: <533116@nixpkgs.nixlore.dev>
References: <533116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533116#issuecomment-5968518161
X-GitHub-Login: truita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved, there seemed to be some incompatibility between zig's release compiler version and the `translate-c` dependency from zine 0.14; it has already been fixed (in zine) upstream in commit [f8d2cda](https://github.com/kristoff-it/zine/commit/f8d2cda6b290584cd593cdefe35486f1e9b0a076) (which I've pinned to instead of the tag) and no changes other than dependency versions have been made between the release and that commit, so I think it's good to go.
