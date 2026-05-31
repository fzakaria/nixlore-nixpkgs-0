From: "cowingtonpost1" <cowingtonpost1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergochat: 2.17.0 -> 2.19.1
Date: Sun, 31 May 2026 21:22:53 +0000
Message-ID: <502133.c4588141694@nixpkgs.nixlore.dev>
In-Reply-To: <502133@nixpkgs.nixlore.dev>
References: <502133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502133#issuecomment-4588141694
X-GitHub-Login: cowingtonpost1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that multiple database backends are supported something will need to be done for go tags to enable the specific backends. I tested this and mysql (which works in the previous version) is not enabled now which would break compatibility. https://github.com/ergochat/ergo/blob/master/docs/BUILD.md#build-tags-and-options
