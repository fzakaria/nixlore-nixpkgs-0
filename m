From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.2109 -> 9.1.2148
Date: Tue, 24 Feb 2026 06:49:48 +0000
Message-ID: <492412.c3949598398@nixpkgs.nixlore.dev>
In-Reply-To: <492412@nixpkgs.nixlore.dev>
References: <492412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492412#issuecomment-3949598398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is suitable for merging directly to master.  The rebuild amount doesn't seem very high, and it's security-relevant (even though nothing critical apparently).  _It would need a force-push to remove the `master..staging` commits._
