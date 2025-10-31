From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Fri, 31 Oct 2025 14:43:51 +0000
Message-ID: <453872.c3473404676@nixpkgs.nixlore.dev>
In-Reply-To: <453872@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#issuecomment-3473404676
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only remark I would have done is to not re-use the `pname` in `fetchPypi`,

You mean to just re-state the string literal rather than to `inherit` it?

> beside that, everything seems to LGTM.

Thanks

> +  pythonImportsCheck = [ "watchgha" ];
>
> Might be a good idea too.

Done, thanks.
