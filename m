From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: migrate to by-name
Date: Tue, 17 Mar 2026 15:52:25 +0000
Message-ID: <498357.r3961873159@nixpkgs.nixlore.dev>
In-Reply-To: <498357@nixpkgs.nixlore.dev>
References: <498357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498357#pullrequestreview-3961873159
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What is the rationale for this? The diff in general looks completely wrong. The `callPackage` with specific overrides for all these packages are there for a reason.
