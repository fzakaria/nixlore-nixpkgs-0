From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix80.{server-mysql,server-pgsql,proxy-mysql,proxy-pgsql,proxy-sqlite,agent,agent2,web,plugins.{ember-plus,mongodb,mssql,postgresql}}: Init at 8.0.0
Date: Fri, 20 Nov 2026 21:40:22 +0000
Message-ID: <583646.c7051274087@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646#issuecomment-7051274087
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should drop the oldest version to not maintain to many at once

I was planning on dropping Zabbix 6.0 when upstream support is dropped, which is on February 28, 2027 (https://www.zabbix.com/life_cycle_and_release_policy).
7.4 support will be dropped quite soon after (May 31, 2027) so then we're back down to just 7.0 and 8.0, with 8.2 expected to drop in September of 2027.
I don't mind to keep maintaining those versions of Zabbix for the relatively short amount of time
