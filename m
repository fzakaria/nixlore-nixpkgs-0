From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo: add mailers option, fix sendmail
Date: Sun, 01 Nov 2026 19:04:09 +0000
Message-ID: <581865.c6562488996@nixpkgs.nixlore.dev>
In-Reply-To: <581865@nixpkgs.nixlore.dev>
References: <581865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581865#issuecomment-6562488996
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the motivation behind using sendmail instead of SMTP? I don't see a point to doing so when SMTP is much simpler and easy to set up, without needing to make all these involved changes.

Also, since this messes with the permissions, it would be nice to have a test that at least checks that the forgejo service can use the sendmail binary, even if we don't test with a full mailserver and everything. Plus, this would need a working sendmail setup, so there should be an assert for it as well, no?
