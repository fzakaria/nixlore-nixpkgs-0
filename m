From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roadrunner: 2025.1.15 -> 3.0.0
Date: Fri, 16 Oct 2026 04:11:48 +0000
Message-ID: <574340.rc4290849762@nixpkgs.nixlore.dev>
In-Reply-To: <574340.patch.eedcabca843b@nixpkgs.nixlore.dev>
References: <574340@nixpkgs.nixlore.dev> <574340.patch.eedcabca843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574340#discussion_r4290849762
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -29,6 +29,15 @@
> 
> +- `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
> +  - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
> +  - The Zipkin tracing exporter has been removed; use OTLP.
> +  - Goridge v4 removes the MessagePack codec; use JSON, protobuf, Gob, or raw payloads for RPC.
> +  - The AMQP driver requires named connections with `config.connection`, and `config.version` has been removed.
> +  - The TCP plugin is not supported; applications using `tcp:` must stay on RoadRunner v2025.

Then, should we keep a roadrunner_2025?
