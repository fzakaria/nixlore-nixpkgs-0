From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: use only the system CA store
Date: Tue, 20 Oct 2026 22:01:01 +0000
Message-ID: <576558.c6302690835@nixpkgs.nixlore.dev>
In-Reply-To: <576558@nixpkgs.nixlore.dev>
References: <576558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576558#issuecomment-6302690835
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little iffy on doing this. 
I understand the motivation, and that we (in nixpkgs) primarily package uv for usage on nixos, but fact is that many people simple consume this package from a dev shell.
Are we sure that we want to change the default behaviour of THE package manager for Python for all systems, without so much as a changelog note?
