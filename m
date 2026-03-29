From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: fix potential build-time buffer overflow
Date: Sun, 29 Mar 2026 11:48:57 +0000
Message-ID: <504664.c4149993157@nixpkgs.nixlore.dev>
In-Reply-To: <504664@nixpkgs.nixlore.dev>
References: <504664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504664#issuecomment-4149993157
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though what does the failure mode become with this change? Presumably something was exceeding the buffer and now it'll just be truncated?
