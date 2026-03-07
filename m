From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 07 Mar 2026 21:13:10 +0000
Message-ID: <493089.r3909670536@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#pullrequestreview-3909670536
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @mana-byte I've replaced dontCheckRuntimeDeps = true; with pythonRemoveDeps = [ "types-certifi" ]; even though you haven't pointed out dontCheckRuntimeDeps as a problem, please let me know if I shouldn't have done so

Mb didn't see that you did that. Let's package this dependency directly in python3Packages.modal since this is old and unmaintained.
Ref: https://pypi.org/project/types-certifi/

NOTE: `types-certifi` has been marked as [obselete](https://github.com/typeshed-internal/stub_uploader/blob/main/data/changelogs/certifi.md)
