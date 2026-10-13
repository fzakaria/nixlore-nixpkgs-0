From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: fix build by reviving prebuilt Firefox 140 ESR
Date: Tue, 13 Oct 2026 21:27:04 +0000
Message-ID: <572466.r5510187833@nixpkgs.nixlore.dev>
In-Reply-To: <572466@nixpkgs.nixlore.dev>
References: <572466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572466#pullrequestreview-5510187833
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blocking over the security concerns of introducing an EOL Firefox. I think including patches for Zotero is more viable here.

To start, maybe try including https://github.com/zotero/zotero/commit/242bbccda5669638169b5baa18c154d1f50f4bed. If that doesn't work, try including some other patches from https://github.com/search?q=repo%3Azotero%2Fzotero+153&type=commits.
