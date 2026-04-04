From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Sat, 04 Apr 2026 17:16:13 +0000
Message-ID: <489143.c4187435314@nixpkgs.nixlore.dev>
In-Reply-To: <489143@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#issuecomment-4187435314
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to include an example like "the current NixOS version" in this error message.

This would require changing option value merging; not viable for this PR.
