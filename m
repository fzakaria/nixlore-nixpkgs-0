From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Mon, 26 Jan 2026 21:09:09 +0000
Message-ID: <478539.rc2729262400@nixpkgs.nixlore.dev>
In-Reply-To: <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2729262400
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

Why no punctuation after `${warning.errormsg}` like in `withError` above?

Additionally, why the capitalization for `Continuing anyway`?

Also, why not match the format `withError`, which has the trailing newline prior to concatenating `error.remediation` (though I suppose the trailing newline only makes sense if remediation exists)?

Lastly, is there a reason to use `errormsg` instead of `msg`, given severity seems to exist apart from the message itself?
