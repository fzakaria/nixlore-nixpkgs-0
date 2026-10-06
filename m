From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Tue, 06 Oct 2026 02:19:28 +0000
Message-ID: <569875.c6007999305@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#issuecomment-6007999305
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For search-ability when grafana is updated to 13.3.2 messages like the following will be present for users of `services.grafana.declarativePlugins`:
```
level=error msg="Stopped prom data source type migration service" service=*promtypemigration.AzurePromMigrationService reason="plugin prometheus not found"
level=error msg="Could not find plugin definition for data source" datasource_type=prometheus
level=error msg="Failed to evaluate rule" attempt=2 max_attempts=3 next_attempt_in=1.621731804s error="the result-set has errors that can be retried: [plugin.notRegistered] plugin not registered"
```
And ui warnings on each graph: "Datasource `<id>` was not found"
