From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wire-desktop: build from source
Date: Wed, 25 Mar 2026 20:02:09 +0000
Message-ID: <499529.r4009509357@nixpkgs.nixlore.dev>
In-Reply-To: <499529@nixpkgs.nixlore.dev>
References: <499529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499529#pullrequestreview-4009509357
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the right direction to take the package in.

The updateScript was already not running automatically because the bot doesn't want to respect the custom commit message and the Linux and macOS version numbers don't match so the message it comes up with is a lie.

I'm not currently using Wire so if you're offering to be an active maintainer you can remove me from the list.
