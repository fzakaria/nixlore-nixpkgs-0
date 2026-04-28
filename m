From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration-ng: stop removed drop-in template instances
Date: Tue, 28 Apr 2026 20:54:49 +0000
Message-ID: <512360.c4338986698@nixpkgs.nixlore.dev>
In-Reply-To: <512360@nixpkgs.nixlore.dev>
References: <512360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512360#issuecomment-4338986698
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured switchTest had a bit too much going on, and a separate test made testing iterations much quicker. 

Totally agree, it's a pain to iterate on. It does however block the unstable channel, which is nice to have. I think we should refactor that test at some point to be less intensive to evaluate, and include the test here
