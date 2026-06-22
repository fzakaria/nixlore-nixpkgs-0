From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert openstack updates
Date: Mon, 22 Jun 2026 09:24:25 +0000
Message-ID: <534161.c4766805340@nixpkgs.nixlore.dev>
In-Reply-To: <534161@nixpkgs.nixlore.dev>
References: <534161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534161#issuecomment-4766805340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openstack mostly deprecates old python versions in major updates. The hash mismatch I am going to fix but we are not going to revert all of that as even with the updates in unstable slight incompatibilities are possible as we do not follow the upstream lock file 100 %.

> @SuperSandro2000 didn't respond regarding why this was backported.

I was pinged in the issue 2 hours ago, which makes it clear why I could not react.
