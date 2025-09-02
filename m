From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Tue, 02 Sep 2025 08:20:24 +0000
Message-ID: <439105.c3244302308@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3244302308
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek I created this PR: https://github.com/NixOS/nixpkgs/pull/439454.

Perhaps you already know how to integrate that into your system, but if not then let me know and I'll post some instructions to give it a test 🙂 

One other question - are there any other files in `/usr/local/etc` created by Multipass? Is it *just* the certificate? Just trying to thinking through if my PR would break existing installations or not.
