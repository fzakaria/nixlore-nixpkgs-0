From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 11:32:23 +0000
Message-ID: <483099.c3810769357@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3810769357
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pjones Thanks for testing this PR. However, all my numerous local and nixpkgs-review runs were successful, as well as ofborg. So I don't get where your failure may come from.

Also: Where does this error occur? In which sub-package?

Edit: Also, some npm failures during build are (currently) expected, as modules like pdf-worker want to cd into pdf.js and run npm ci and npm build there. We already did that wile building e.g. pdf.js, so they are harmless.
