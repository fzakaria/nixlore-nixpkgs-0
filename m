From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Wed, 06 May 2026 18:27:14 +0000
Message-ID: <514839.c4390841580@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4390841580
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, considering the cutoff for 26.05 is soon I think we need to decide something ASAP, otherwise we risk this regression appearing in the next stable release.

IMO I would merge this for the next release and after the cutoff we may revert this and find a better solution later. But what do you think @afh?
