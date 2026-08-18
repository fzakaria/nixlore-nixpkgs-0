From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Tue, 18 Aug 2026 10:57:40 +0000
Message-ID: <551110.c5327202642@nixpkgs.nixlore.dev>
In-Reply-To: <551110@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#issuecomment-5327202642
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One design consideration: with `fetchgit` the tangled permalinks are easy to click in the github UI, making the DID identifiers not appear very opaque. This new way with `did = "...";` on the other hand requires some copy-paste action from the user to be able to check and view the repo. Would it perhaps be better UX to support or require the DID's to be in the form of a valid click-able https url?
