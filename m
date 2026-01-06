From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Tue, 06 Jan 2026 18:34:41 +0000
Message-ID: <477422.r3632026686@nixpkgs.nixlore.dev>
In-Reply-To: <477422@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#pullrequestreview-3632026686
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That in-app v2 compatibility is neat, let's skip adding warnings/asserts in the module.
It's only 2 environment variables that are removed and there are many other breaking changes that we can't really cover.
