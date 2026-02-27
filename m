From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Fri, 27 Feb 2026 02:59:55 +0000
Message-ID: <469315.c3970443063@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3970443063
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the code of this module looks solid now.

It did occur to me though, one thing I'm not sure about now is how we want to handle the transition from the chromium module to this one.

I think the strategy that makes the most sense to me would be to just rename the /etc/brave/ entries in this module from
`default.json` and `extra.json`
to something like
`nixos_default.json` and `nixos_extra.json`
which would allow this module's policies AND the chromium module's policies to coexist for now, until they remove us.

Open to ideas, though.
