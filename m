From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: 2.14.0 -> 2.15.0
Date: Mon, 15 Jun 2026 22:42:38 +0000
Message-ID: <521339.c4713064391@nixpkgs.nixlore.dev>
In-Reply-To: <521339@nixpkgs.nixlore.dev>
References: <521339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521339#issuecomment-4713064391
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think that's typical for staging mass rebuilds, simply too many to run a full build-all-changed. Built some important direct dependers and they seem to be OK, and verified that soversion is unchanged for direct dependers that need patchelf shenanigans. Anything beyond that will make itself known in staging-next.
