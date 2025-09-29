From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Mon, 29 Sep 2025 17:03:55 +0000
Message-ID: <440226.c3348083627@nixpkgs.nixlore.dev>
In-Reply-To: <440226@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#issuecomment-3348083627
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is, if the patch included here is taken verbatim from upstream, if changes had to be made for it to apply then vendoring it is of course reasonable.

Yeah, unfortunately I did have to make a small tweak to get it to apply cleanly.

> given that my cluster setup takes pains to side-step some of the systemd logic (for reasons)

Ah yes, I feel like I can guess what some of those reasons might be 😁. I'm hoping to help smooth some of those other ceph tooling systemd expectations in the future. Thanks!
