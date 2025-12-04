From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack: Built against deprecated `rio-0.1.23.0` (which has a serious bug), and fails
Date: Thu, 04 Dec 2025 07:41:44 +0000
Message-ID: <467614.c3610711123@nixpkgs.nixlore.dev>
In-Reply-To: <467614@nixpkgs.nixlore.dev>
References: <467614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467614#issuecomment-3610711123
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be fixed by #466258 (which upgrades `rio` to a non-broken version), which is still a draft.  Perhaps there is a way to get this backported into 25.11, or even just the `rio` upgrade.  As of now, Stack is completely unusable (at least for me) in stable nixpkgs.
