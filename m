From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Tue, 10 Feb 2026 02:08:20 +0000
Message-ID: <485380.rc2785415537@nixpkgs.nixlore.dev>
In-Reply-To: <485380.patch.0650c7b31690@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev> <485380.patch.0650c7b31690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#discussion_r2785415537
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh

@reckenrode what do you think of this?  I think it probably broke after 76a8ffa6d8d2f93b81d4e9be327a01cab1c893c0
