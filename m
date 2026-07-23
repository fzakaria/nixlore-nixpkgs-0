From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.drf-spectacular-sidecar: 2026.1.1 -> 2026.7.1
Date: Thu, 23 Jul 2026 20:31:04 +0000
Message-ID: <442304.c5063107159@nixpkgs.nixlore.dev>
In-Reply-To: <442304@nixpkgs.nixlore.dev>
References: <442304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442304#issuecomment-5063107159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lasuite-docs

fails because of langfuse which has another PR open

> authentik

fails because of django-postgres-extra, django-dramatiq-postgres and django-tenants in pythonMetadataCheckPhase

> netboxPlugins.netbox-custom-objects

Is unfree and even when allowed fails by itself.
