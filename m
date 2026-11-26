From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use proper flag to disable install banner
Date: Thu, 26 Nov 2026 18:24:47 +0000
Message-ID: <591935.r6078951015@nixpkgs.nixlore.dev>
In-Reply-To: <591935@nixpkgs.nixlore.dev>
References: <591935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591935#pullrequestreview-6078951015
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine in principle and on all our major platforms. does lose the log messages like
```
Installed Go for linux/amd64 in /build/go
Installed commands in /build/go/bin
```
but that's fine /shrug

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
