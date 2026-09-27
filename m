From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisrs: init at 0.1.27
Date: Sun, 27 Sep 2026 00:18:33 +0000
Message-ID: <551545.c5851208797@nixpkgs.nixlore.dev>
In-Reply-To: <551545@nixpkgs.nixlore.dev>
References: <551545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551545#issuecomment-5851208797
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac thanks — added a comment above `postInstall` explaining why `contrib/99-whisrs.rules` is not installed. I also bumped to 0.1.27 (latest upstream); no packaging changes were needed and the test suite passes.
