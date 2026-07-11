From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge: No module named pkg_resources
Date: Sat, 11 Jul 2026 01:28:18 +0000
Message-ID: <540545.c4941121675@nixpkgs.nixlore.dev>
In-Reply-To: <540545@nixpkgs.nixlore.dev>
References: <540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540545#issuecomment-4941121675
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes no sense. 

Yup. Thanks for the correction/clarification. I saw this one while looking for a fix for a different thing and was just moving too quickly.

But it does look like it's affected due to the "pkg_resources was removed in setuptools 82" bit and, I assume, a recent Python version bump across nixpkgs.
