From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: add warning to check timestamp
Date: Thu, 11 Sep 2025 16:27:25 +0000
Message-ID: <442057.r3212660932@nixpkgs.nixlore.dev>
In-Reply-To: <442057@nixpkgs.nixlore.dev>
References: <442057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442057#pullrequestreview-3212660932
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Need a comment to make sure this doesn't happen again, for example:
```
# WARNING: This Wayback Machine URL redirects to the closest timestamp.
# Future maintainers must manually check the timestamp exists.
```
