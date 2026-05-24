From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sun, 24 May 2026 13:27:16 +0000
Message-ID: <510698.r4352871042@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#pullrequestreview-4352871042
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving after adding my suggestions.

Notably:

- Disable type merging: Its broken if the payload contains a non-comparable function.
  Not allowing type-merging should be fine for this type imho.
- Handle error cases for better debugging.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
