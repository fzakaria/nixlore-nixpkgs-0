From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{synchronizer,smtml},owi: update
Date: Tue, 30 Dec 2025 10:04:56 +0000
Message-ID: <473303.c3698899528@nixpkgs.nixlore.dev>
In-Reply-To: <473303@nixpkgs.nixlore.dev>
References: <473303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473303#issuecomment-3698899528
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redianthus Did you update owi by first running its updateScript, or did you update it completely manually? Getting a failure when trying to run its updateScript now:

```
+ new_version=0.2-unstable-2025-12-21
+ popd
+ update-source-version owi 0.2-unstable-2025-12-21 --rev=014840cd9d87c912577822b171407bf7453373f0
update-source-version: error: Failed to replace source revision '014840cd9d87c912577822b171407bf7453373f0' to '014840cd9d87c912577822b171407bf7453373f0' in 'owi'!
```

It wants the `version` of this to be `0.2-unstable-2025-12-21` instead. Dec 21 instead of 22.
