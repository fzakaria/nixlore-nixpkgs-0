From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: enable signature inspection
Date: Thu, 03 Dec 2026 14:20:22 +0000
Message-ID: <592642.r6170781063@nixpkgs.nixlore.dev>
In-Reply-To: <592642@nixpkgs.nixlore.dev>
References: <592642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642#pullrequestreview-6170781063
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Makes sense to enable openssl by default both because upstream defaults it to enabled and because modules are now signed by default. I suggest we still add an opt-out option.
