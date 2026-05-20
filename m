From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix Darwin build
Date: Wed, 20 May 2026 15:25:08 +0000
Message-ID: <522076.r4329873412@nixpkgs.nixlore.dev>
In-Reply-To: <522076@nixpkgs.nixlore.dev>
References: <522076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522076#pullrequestreview-4329873412
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM so far!
I guess adding `__darwinAllowLocalNetworking = true;` wouldn't hurt?

Reviewed-by: arunoruto <arunoruto@users.noreply.github.com>
