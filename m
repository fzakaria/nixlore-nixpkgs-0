From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: specify propagatedBuildOutputs, drop python from `dev` output
Date: Mon, 10 Aug 2026 10:43:18 +0000
Message-ID: <550672.r4895927200@nixpkgs.nixlore.dev>
In-Reply-To: <550672@nixpkgs.nixlore.dev>
References: <550672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550672#pullrequestreview-4895927200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, sounds reasonable. `bin` output only contains the `libinput` binary and most dependents probably only need `libinput.so` anyway.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
