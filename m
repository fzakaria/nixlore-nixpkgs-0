From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Wed, 07 Jan 2026 14:04:49 +0000
Message-ID: <434461.c3719044516@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3719044516
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK; just that they support multiple versions upstream is not enough of a reason (to me, at least) to create two different packages in Nixpkgs. If there is no reason _for Nixpkgs users_ to require keeping the 2.x version, then we shouldn't do it. If no such argument has been brought up, we should default to updating instead of adding a new package.

Now that I merged the update to 2.x - I can tell for sure that nobody is relying on that version: The build was previously entirely broken, so there is no reason to keep it. We should just update the existing package to v3 instead.

Once the other PR is merged, I'll rebase this PR here and turn it into an update of the existing package.
