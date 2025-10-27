From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: apply fix for CVE-2025-62813
Date: Mon, 27 Oct 2025 09:19:18 +0000
Message-ID: <455945.c3450240431@nixpkgs.nixlore.dev>
In-Reply-To: <455945@nixpkgs.nixlore.dev>
References: <455945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455945#issuecomment-3450240431
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does nixpkgs have a repo wide stance regarding disputed CVEs?
> FWIW, I don't feel comfortable with bowing to a system that puts the burden of proof on the accused.

Not it does not and yes the CVE system has shortcomings. It is not really a new thing and the general increase of published CVEs in the recent years does not help.

I preferred to apply the patch anyway because:
* patch has been merged upstream
* it is small/relatively contained
* it marks the CVE as "treated" on the nixpkgs side which will limit the chance of another nixpkgs maintainers or consumers to waste some time analyzing the issue
* we do not really have a way to dismiss CVE within nixpkgs

For the records I have also contacted MITRE to have the CVE status changed :)
