From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_opencloud_3.7.0_=E2=86=92_4.1.0?=
Date: Sun, 18 Jan 2026 13:28:05 +0000
Message-ID: <480792.c3765292151@nixpkgs.nixlore.dev>
In-Reply-To: <480792@nixpkgs.nixlore.dev>
References: <480792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480792#issuecomment-3765292151
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 it sohuld be possible to just backport the security, patch. from the 2 release notes, one is only cli related, but as far as I understand the other one can be exploited for XSS
<https://github.com/syntax-tree/mdast-util-to-hast/security/advisories/GHSA-4fh9-h7wg-q85m>

but I currently see no way of exploiting it in opencloud directly, as far as i can see, they do some extra sanitization already in the web. I will try some more stuff out, but it should be safe to not backport.
