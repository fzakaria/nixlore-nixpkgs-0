From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 260728-bbde8f452 -> 260919-28c46a116
Date: Fri, 09 Oct 2026 18:58:20 +0000
Message-ID: <565342.c6087329480@nixpkgs.nixlore.dev>
In-Reply-To: <565342@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342#issuecomment-6087329480
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey figured out the issue, a cached FOD hash was masking the fact that applying some of the earlier feedback to the models derivation resulted in breaking its build (since the unpack phase was no longer running). Should be fixed now in case you want to try again!
