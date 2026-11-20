From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot_2_3: mark insecure
Date: Fri, 20 Nov 2026 21:19:40 +0000
Message-ID: <590955.r5999564866@nixpkgs.nixlore.dev>
In-Reply-To: <590955@nixpkgs.nixlore.dev>
References: <590955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590955#pullrequestreview-5999564866
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

hm, this is my first time hearing of dovecot 2.3 being EOL, previously they always continued to provide security updates to the previous release (at least, going by https://endoflife.date/dovecot).

I also cannot find any archived copy of https://dovecot.org/download/eol on the web archive, which makes me wonder for how long it's been up.

Anyhow, if that is indeed upstream's intention, hitting 2.3 with `knownVulnerabilities` is indeed the best step to take from our side - I fully agree that we shouldn't touch the `stateVersion` check. Thanks for bringing this up!

Reviewed-by: Jappie3 <Jappie3@users.noreply.github.com>
