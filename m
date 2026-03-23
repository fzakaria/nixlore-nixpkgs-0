From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport staging-25.11] Various: Move to Qt6
Date: Mon, 23 Mar 2026 05:02:06 +0000
Message-ID: <500663.c4108019744@nixpkgs.nixlore.dev>
In-Reply-To: <500663@nixpkgs.nixlore.dev>
References: <500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500663#issuecomment-4108019744
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all packages, except spyder and magicui build on 25.11 ( this PR doesnt fix magicui )

if someone familiar with all other packages in this PR can test them on 25.11 ( with this PR ) then we can backport PR as is, otherwise we can backport just spyder change
