From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epiphany: fix CVE-2026-18487
Date: Sat, 08 Aug 2026 11:52:58 +0000
Message-ID: <550314.r4888754641@nixpkgs.nixlore.dev>
In-Reply-To: <550314@nixpkgs.nixlore.dev>
References: <550314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550314#pullrequestreview-4888754641
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Ran GNOME Web before/after these changes. 

- On master entering `testspoof.com:80@example.com` shows `testspoof.com` in the address bar.
- With this PR GNOME Web no longer displays the username part of the address as the domain in the address bar, showing `example.com` for the example above.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
