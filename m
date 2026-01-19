From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libxml2{,_13}: fix 3 CVEs
Date: Mon, 19 Jan 2026 13:23:53 +0000
Message-ID: <480844.c3768322448@nixpkgs.nixlore.dev>
In-Reply-To: <480844@nixpkgs.nixlore.dev>
References: <480844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480844#issuecomment-3768322448
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I had more luck testing this locally by rebasing your changes onto the merge base of nixpkgs-unstable and staging, because it only rebuilds those packages affected by these patches.
