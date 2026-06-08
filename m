From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.strawberry-graphql: 0.289.2 -> 0.316.0, python3Packages.cross-web: 0.4.1 -> 0.7.0, python3Packages.strawberry-django: 0.75.1 -> 0.86.0
Date: Mon, 08 Jun 2026 21:30:27 +0000
Message-ID: <528725.c4653725155@nixpkgs.nixlore.dev>
In-Reply-To: <528725@nixpkgs.nixlore.dev>
References: <528725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528725#issuecomment-4653725155
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be backported to `26.05`?

Current status of the packages is as it was for that PR currently in unstable (`0.289.2`).

Thus, for `stawberry-django`, the following advisories apply:

 - GHSA-x97m-qp5c-w9xj  (CVE-2026-45739) 
 - GHSA-qfwv-87qj-98xq (CVE-2026-47706) 
 - GHSA-fr49-mhgj-crfc (CVE-2026-47707) 
 - GHSA-vpwc-v33q-mq89 (CVE-2026-35523) 
 - GHSA-hv3w-m4g2-5x77 (CVE-2026-35526)
