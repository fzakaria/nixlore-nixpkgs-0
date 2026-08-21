From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-oauth-toolkit: 3.3.0 -> 3.4.1
Date: Fri, 21 Aug 2026 21:33:51 +0000
Message-ID: <555105.c5375648181@nixpkgs.nixlore.dev>
In-Reply-To: <555105@nixpkgs.nixlore.dev>
References: <555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555105#issuecomment-5375648181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * froide

Al lot of tests fail with:

```
froide> E           django.db.utils.ProgrammingError: column "registration_source" of relation "account_application" does not exist
froide> E           LINE 1: ...p_authorization", "algorithm", "allowed_origins", "registrat...
```

not sure if this is from this PR.

> * inventree

build locally, maybe flaky

> * netboxPlugins.netbox-custom-objects

known broken
