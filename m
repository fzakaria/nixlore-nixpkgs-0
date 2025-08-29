From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: remove subuid/subgid ranges to fix UID allocation errors
Date: Fri, 29 Aug 2025 06:32:43 +0000
Message-ID: <437903.c3235890873@nixpkgs.nixlore.dev>
In-Reply-To: <437903@nixpkgs.nixlore.dev>
References: <437903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437903#issuecomment-3235890873
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reason to limit it to 10000 instead of the actual max?

100x increase from what it was before. So 10k users.
