From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: Fix version parsing on Darwin
Date: Mon, 01 Dec 2025 08:25:16 +0000
Message-ID: <466761.c3595230483@nixpkgs.nixlore.dev>
In-Reply-To: <466761@nixpkgs.nixlore.dev>
References: <466761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466761#issuecomment-3595230483
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd prefer a different detection mechanism, since llef from nixpkgs could also be used with system lldb (which I have done in the past for different reasons). Maybe detecting clang in the version string? Or regexing the version string, if someone is up for that.

Anyway I think we can ship a patch like this but we also should try upstreaming, since even outside of nixpkgs some people are running their own patched lldb on their Macs, and they could benefit too
