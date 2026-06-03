From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 21:12:32 +0000
Message-ID: <521962.c4616759392@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#issuecomment-4616759392
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tilde error is almost certainly some kind of shell expansion error. (do you use relative paths for XDG_*?)

for sure and no. im raising this because for osu-lazer on linux, i dont have this behavior (at least a while back) whereas on darwin... we need to make sure if this is (or not) introduced by packaging, or upstream issue
