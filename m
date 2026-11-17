From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Tue, 17 Nov 2026 14:51:53 +0000
Message-ID: <589077.r5940707670@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#pullrequestreview-5940707670
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reverting a change is most often a normal change, even if natural reviewer list does include the original author in addition to the relevant maintainers. We have other controversial changes, too.

Documenting fast-merged reverts as emergency case makes sense, but then it should be done in sync with `maintainers/README.md` — right now there is the documented case of security team overriding review expectations for critical security updates, if we add extra types of recognised emergencies, we should discuss whether they apply there.
