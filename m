From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats/systemd: make format a function
Date: Mon, 13 Oct 2025 10:37:33 +0000
Message-ID: <448460.r3330939096@nixpkgs.nixlore.dev>
In-Reply-To: <448460@nixpkgs.nixlore.dev>
References: <448460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448460#pullrequestreview-3330939096
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do want to keep the warning. but there's a typo that needs to be changed.

I don't think we also need to add the warning to `.type`.  I don't see a case where people would use `.type` but not `.generate`
