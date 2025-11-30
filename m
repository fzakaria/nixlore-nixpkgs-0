From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.5.0 -> 2.0.2
Date: Sun, 30 Nov 2025 23:37:10 +0000
Message-ID: <466665.c3593868655@nixpkgs.nixlore.dev>
In-Reply-To: <466665@nixpkgs.nixlore.dev>
References: <466665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466665#issuecomment-3593868655
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing @gileri and finding the corresponding issue.

As far as I can tell this update will likely require new/separate packaging for the frontend. We could try to match upstreams all-in-one jars, but it seems like properly packaging both as separate derivations is better/preferred by upstream. I can try to do this but a comment from the module/package maintainers on what direction you want to take here would be appreciated.

The aforementioned issue points to the [unified docker image](https://github.com/Stirling-Tools/Stirling-PDF/tree/V2-master/docker/unified) which outlines quite well what configuration the module then needs to provide afterward.
