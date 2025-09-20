From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 18:15:30 +0000
Message-ID: <444420.c3315151174@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315151174
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have never worried about backporting a backwards‐compatible “foo: 1.2 → 1.3” commit that happens to drop a dependency on `libbar`, which is a breaking `.override` interface change too.
