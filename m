From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 8.2.4 -> 8.3.0
Date: Fri, 18 Sep 2026 06:35:21 +0000
Message-ID: <563525.c5726178217@nixpkgs.nixlore.dev>
In-Reply-To: <563525@nixpkgs.nixlore.dev>
References: <563525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563525#issuecomment-5726178217
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a breaking change with some impact, having to perform a manual migration step.
Security section lists, what seems to a be platform behaviour change rather than a security vulnerability, "Prevent a moderator to change user role".
Other items in the security section are all hardening options, not fixing any urgent vulnerabilities.

I think for the above reasons this need not be backported to stable.
