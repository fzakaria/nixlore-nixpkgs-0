From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: custom remediation messages
Date: Fri, 31 Oct 2025 01:31:06 +0000
Message-ID: <456908.c3470954660@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908#issuecomment-3470954660
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RFC implementation ... superseded by https://github.com/NixOS/nixpkgs/pull/338267

Thanks, wasn't aware of the rework and didn't go too far searching.
I there's a proper implementation there, with tests, and with Adam calling "use `concatMap`" at people :)

The `config.cudaSupport` change and the release aside, I'm very much of the opinion that we do not need to finish all of that upfront before we start actually replacing ad hoc `warn`s and `assert`s with more future-proof and rfc-compatible `meta.problems`. We just can't advertise them or call them public, but that's about it. That's why the diff for check-meta here is -300 +400, of which 300 are indent changes coming from nixfmt.

[Accidentally clicked C-Return]

That said, I agree about the timing, _and_ also appreciate that Connor's hope was to merge the PR before October...
