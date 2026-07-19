From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: skip flakey test
Date: Sun, 19 Jul 2026 15:44:37 +0000
Message-ID: <542047.c5016338638@nixpkgs.nixlore.dev>
In-Reply-To: <542047@nixpkgs.nixlore.dev>
References: <542047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542047#issuecomment-5016338638
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR skipped

```
topology::test::reload::topology_reload_preserves_enrichment_table_state
```

but I'm also experiencing flakiness with

```
topology::test::reload::topology_reload_reuses_removed_enrichment_table_source_key
```

Oddly it only seems to be flaky when building on Aarch64. Maybe the tests just have tight timing constraints?
