From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Mon, 26 Oct 2026 00:06:04 +0000
Message-ID: <512577.c6405262803@nixpkgs.nixlore.dev>
In-Reply-To: <512577@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#issuecomment-6405262803
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot get any container tests to run to see if this effects them. But I do not think this change does? Can you confirm this?

You mean NixOS containers? I have a backwards compatibility test suite in my other repo. I'll give that another quick run but it has been tested previously and this specific change doesn't otherwise effect them.
