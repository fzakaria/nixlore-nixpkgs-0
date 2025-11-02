From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Sun, 02 Nov 2025 05:49:44 +0000
Message-ID: <457684.c3477479095@nixpkgs.nixlore.dev>
In-Reply-To: <457684@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#issuecomment-3477479095
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that since `curl-impersonate-ff` suffers from many serious vulnerabilities, is unmaintained upstream for years, and our packaged `curl-impersonate` can replace its functionality, we should be fine to get a freeze exemption for this. `curl-impersonate-ff` is a leaf package so the potential blast radius is very low. cc @leona-ya @jopejoe1
