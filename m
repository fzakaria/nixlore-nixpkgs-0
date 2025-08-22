From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 00:33:48 +0000
Message-ID: <435345.c3212571069@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3212571069
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks freebsd cross and I expect it'll break freebsd native as well.
> 
> Both are working currently on master with #435725.

I'm surprised this breaks freebsd, as looking at the docs, full source bootstrapping should be well-supported by upstream. Should I switch to binary bootstrap for freebsd?

Alternatively, does it work with the changes from the linked PR?
