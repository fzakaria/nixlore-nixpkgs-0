From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 02:19:41 +0000
Message-ID: <523179.c4700444657@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#issuecomment-4700444657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also just noticed that upstream migrated to Python 3.14 like HASS...

This will require #521373 for the pdynatic update and an update to aws-sam-translator which is required through fastmcp -> pydocket -> py-key-value-aio -> types-aiobotocore-dynamodb -> aiobotocore -> cfn-lint. I will drop the 3.14 update for now, send a PR to staging for aws-sam-translator and after we have merged this one, I can open another PR to get MASS to 3.14.
