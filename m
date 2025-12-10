From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.playwright: 1.54.0 -> 1.57.0
Date: Wed, 10 Dec 2025 05:43:23 +0000
Message-ID: <463436.c3635485563@nixpkgs.nixlore.dev>
In-Reply-To: <463436@nixpkgs.nixlore.dev>
References: <463436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463436#issuecomment-3635485563
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update produced empty hashes. Playwright 1.57 switched from chromium to chrome for testing so update script and packages need to be migrated for 1.57. Current effort with update to 1.56.1 https://github.com/NixOS/nixpkgs/pull/460313
