From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 13:54:21 +0000
Message-ID: <544393.c5356854641@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5356854641
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked the logs of moonshine service, got only one instance of error right after update. No errors since. Manually restarting the service also does not give errors. It is probably false error since it's not deterministic.

A non-deterministic error would still be an error...

Not sure why you're not also seeing this on restarts, since the PR doesn't do anything yet to make sleep inhibition work so I would expect it to fail consistently (which it does here).
