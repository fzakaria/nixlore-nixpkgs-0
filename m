From: "mmkaram" <mmkaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian-cli: init at 0.2.2
Date: Wed, 11 Feb 2026 21:22:06 +0000
Message-ID: <486424.c3887294257@nixpkgs.nixlore.dev>
In-Reply-To: <486424@nixpkgs.nixlore.dev>
References: <486424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486424#issuecomment-3887294257
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I was researching if there was a previous attempt before I try my hand at packaging the new obsidian-cli, this is great first step!
Although, @halbachj, there's a couple of things missing from this PR I believe. Firstly, I can't seem to find you in the maintainers file. Once you do add yourself though, please also add yourself as a maintainer to lib.mainters section of the derivation file.
Also, this should be one single commit called `obsidian-cli: init at 0.2.2`, as I see it now there's two commits attached to this PR (`[7543f20](https://github.com/NixOS/nixpkgs/pull/486424/commits/7543f20702b52f2cfbbb61317f9504e7552df62b)` and `[e99b5ea](https://github.com/NixOS/nixpkgs/pull/486424/commits/e99b5eaacd423ce02dd518edce5f4a3aa85dc99e)`)
