From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: build python library
Date: Fri, 23 Oct 2026 01:23:25 +0000
Message-ID: <577607.r5622859321@nixpkgs.nixlore.dev>
In-Reply-To: <577607@nixpkgs.nixlore.dev>
References: <577607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577607#pullrequestreview-5622859321
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

can confirm this seems to properly install the python library. i think this is a good move; a screen reader such as orca is pretty critical for folks and i don't want to ship a broken one for the next 2+ weeks it takes for the merge of the next staging cycle. i think the rebuild counts are acceptable; as per [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds), this is a "consider" for sending to staging anyway.

also probably fixes build failures such as #577420?

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
