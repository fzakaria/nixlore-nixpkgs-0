From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Mon, 22 Dec 2025 11:54:08 +0000
Message-ID: <434461.c3681749562@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3681749562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AF developers support both branches for a while (I googled EOL in Apr 2026), thus why I didn't wipe the 2.x package, I created a PR updating the 2.x as well (it probably needs similar fixes as this one)

OK; just that they support multiple versions upstream is not enough of a reason (to me, at least) to create two different packages in Nixpkgs. If there is no reason *for Nixpkgs users* to require keeping the 2.x version, then we shouldn't do it. If no such argument has been brought up, we should default to updating instead of adding a new package.
