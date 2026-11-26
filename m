From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater/update-source-version: split an error case
Date: Thu, 26 Nov 2026 23:54:04 +0000
Message-ID: <593910.r6081726814@nixpkgs.nixlore.dev>
In-Reply-To: <593910@nixpkgs.nixlore.dev>
References: <593910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593910#pullrequestreview-6081726814
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn't test but diff looks good.

Should we compare `oldHashEscaped` instead? But it may be equivalent since escaping the temp hash does not change it?

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
