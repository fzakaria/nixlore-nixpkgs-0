From: "Xu-jinhua" <Xu-jinhua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: fix rendering with non-C numeric locales
Date: Wed, 08 Jul 2026 03:59:10 +0000
Message-ID: <539457.c4911241308@nixpkgs.nixlore.dev>
In-Reply-To: <539457@nixpkgs.nixlore.dev>
References: <539457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539457#issuecomment-4911241308
X-GitHub-Login: Xu-jinhua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is triggered by decimal-comma numeric locales such as `it_IT.UTF-8`.

WeChat appears to parse some UI-related numeric values incorrectly, causing chat bubbles, icons, and window controls to disappear.

Setting `LC_NUMERIC=C` to fix it.
