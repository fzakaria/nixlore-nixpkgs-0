From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 20 Mar 2026 21:22:54 +0000
Message-ID: <446307.c4101026466@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4101026466
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I assume that they introduced a breaking change
>
> Are you using 1.7.6 also? I am currently using this PR's nixpkg recipe, but have an automated action in my repo to update the version.

https://emojis.tornaxo7.de/peepoYes.png

Here's my output of `cscli version`:
```
[root@simple:~]# cscli version
version: v1.7.6
Codename: alphaga
BuildDate: 1970-01-01_00:00:00
GoVersion: 1.25.7
Platform: linux
libre2: WebAssembly
User-Agent: crowdsec/v1.7.6-linux
Constraint_parser: >= 1.0, <= 3.0
Constraint_scenario: >= 1.0, <= 3.0
Constraint_api: v1
Constraint_acquis: >= 1.0, < 2.0
Built-in optional components: cscli_setup, datasource_appsec, datasource_cloudwatch, datasource_docker, datasource_file, datasource_http, datasource_journalctl, datasource_k8s-audit, datasource_kafka, datasource_kinesis, datasource_loki, datasource_s3, datasource_syslog, datasource_victorialogs, datasource_wineventlog, db_mysql, db_postgres, db_sqlite
```
