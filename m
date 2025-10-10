From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenglrecorder: fix build against cmake 4
Date: Fri, 10 Oct 2025 09:06:40 +0000
Message-ID: <449352.c3388990334@nixpkgs.nixlore.dev>
In-Reply-To: <449352@nixpkgs.nixlore.dev>
References: <449352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449352#issuecomment-3388990334
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be fixed. the patch was merged upstream, so the `fetchpatch` is referencing an actual commit that lives on `master`.

actually, we could just bump `libopenglrecorder` to the latest version: the only new commit is the commit we'd otherwise be cherry-picking. here's what that would look like: https://github.com/NixOS/nixpkgs/pull/449888

thanks for teaching about Github's commit gc'ing btw -- did not know they did that.
