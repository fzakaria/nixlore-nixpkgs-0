From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpijul: add mirror support
Date: Mon, 08 Dec 2025 14:00:11 +0000
Message-ID: <467890.c3627080118@nixpkgs.nixlore.dev>
In-Reply-To: <467890@nixpkgs.nixlore.dev>
References: <467890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467890#issuecomment-3627080118
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am pretty leery of mirror support in general. I've never seen a proposal about how to validate it as a code reviewer.

That was kind of the idea… to kick off a tricky ball. The `curl` in `fetchZip` does `urls` but I don’t agree with this API as you can provide an empty list. `url` + `mirrors` works as a non-empty list when combined while expressing what the canonical repository is.

@philiptaron
