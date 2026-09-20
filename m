From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sun, 20 Sep 2026 20:50:56 +0000
Message-ID: <564824.c5752575007@nixpkgs.nixlore.dev>
In-Reply-To: <564824@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#issuecomment-5752575007
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were right. It must be wrapped or the environment variable would not be read; my testing method was flawed. I am no longer seeing the error with the latest commit.
