From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-transformers: 5.2.1 -> 5.2.2
Date: Tue, 27 Jan 2026 23:15:36 +0000
Message-ID: <484397.c3808046256@nixpkgs.nixlore.dev>
In-Reply-To: <484397@nixpkgs.nixlore.dev>
References: <484397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484397#issuecomment-3808046256
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > New optional dep on httpx.
> 
> Yes, I saw that, but they didn't update their `pyproject.toml` adequately. Where would you add it actually.

They replaced `requests` with `httpx`, but we didn't add `requests` either, so, do nothing?
