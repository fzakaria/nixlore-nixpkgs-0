From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_18
Date: Tue, 07 Oct 2025 10:14:00 +0000
Message-ID: <449263.c3376143421@nixpkgs.nixlore.dev>
In-Reply-To: <449263@nixpkgs.nixlore.dev>
References: <449263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449263#issuecomment-3376143421
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ERROR:  failed NUMA pages inquiry: Operation not permitted`

Certainly does *not* read like a formatting issue.

@Ma27 didn't we have to disable some tests for NUMA? Maybe we need to disable these, too?
