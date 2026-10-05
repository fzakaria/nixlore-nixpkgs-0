From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 1.15.2 -> 1.15.3
Date: Mon, 05 Oct 2026 23:41:31 +0000
Message-ID: <569030.c6005629270@nixpkgs.nixlore.dev>
In-Reply-To: <569030@nixpkgs.nixlore.dev>
References: <569030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569030#issuecomment-6005629270
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the NixOS test, it seems that the migrations are somewhat broken? Small snippet of the failure:
```
dawarich-init-db-start[937]: Running primary database migrations...
postgres[1021]: [1021] ERROR:  relation "flipper_features" does not exist at character 523
```
Anyways, in the end the test ran fine, so perhaps it's another upstream bug.
