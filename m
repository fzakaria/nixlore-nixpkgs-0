From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: 3.63.0 -> 3.66.0; remove meta.broken and meta.knownVulnerabilities
Date: Sun, 08 Nov 2026 09:23:06 +0000
Message-ID: <584126.c6719767910@nixpkgs.nixlore.dev>
In-Reply-To: <584126@nixpkgs.nixlore.dev>
References: <584126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584126#issuecomment-6719767910
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what changed?

Nothing has changed, but after some time has passed and having reconsidered this, I don't think using `meta.knownVulnerabilities` here is appropriate anymore.

Adding it in the first place was an emergency decision, based on the community's concerns that the upstream project had been "compromised" after the ownership change. Of course, this was just a community concern, and there was no actual evidence of the new owners doing anything malicious.

Since then, the new owners have continued maintaining the project, and there's still no evidence of any unsafe behavior. I think users of alist should also be well aware of the ownership change by now.

So I'd rather mention the ownership change in `longDescription` instead of keeping `meta.knownVulnerabilities` here. I think it should be reserved for actual known and disclosed vulnerabilities, rather than used as a way to express concerns about a project's ownership.
