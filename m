From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.29.0 -> 0.30.1
Date: Tue, 13 Jan 2026 20:48:49 +0000
Message-ID: <477146.r3657887571@nixpkgs.nixlore.dev>
In-Reply-To: <477146@nixpkgs.nixlore.dev>
References: <477146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477146#pullrequestreview-3657887571
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Package bump is working fine by itself but it breaks a test as it's now required to pass at least some modules:

```
time=2026-01-13T20:46:54.129Z level=INFO source=main.go:218 msg="Starting snmp_exporter" version="(version=, branch=, revision=unknown)" concurrency=0x4000013490 debug_s>
time=2026-01-13T20:46:54.129Z level=INFO source=main.go:219 msg="operational information" build_context="(go=go1.25.5, platform=linux/arm64, user=, date=, tags=unknown)"
time=2026-01-13T20:46:54.130Z level=ERROR source=main.go:232 msg="Configuration is missing Modules. Did you provide any configuration file?"
```
