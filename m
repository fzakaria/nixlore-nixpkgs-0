From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Thu, 21 May 2026 21:07:22 +0000
Message-ID: <519431.c4512779486@nixpkgs.nixlore.dev>
In-Reply-To: <519431@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#issuecomment-4512779486
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the culprit (see https://github.com/zotero/zotero/pull/5926), and fix it here with a patch. We need to adapt the patches anyway on the next release, as upstream added a `mkdir -p` we have in our patches.
Let's test the build again, and if successful we are golden: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/26253139806 (ehh, there is a failing firefox-esr build for darwin on master)
