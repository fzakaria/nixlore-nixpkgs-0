From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: update to b9503 and use nodejs_latest
Date: Thu, 04 Jun 2026 11:40:53 +0000
Message-ID: <527923.c4621798501@nixpkgs.nixlore.dev>
In-Reply-To: <527923@nixpkgs.nixlore.dev>
References: <527923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527923#issuecomment-4621798501
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it because the current nodejs points to 24 by default instead of 26?

Yes exactly. It could be a temporary workaround until nixpkgs contains an lts version containing the fix (i.e., some version `>24.15.0`).
