From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Sat, 13 Dec 2025 22:34:18 +0000
Message-ID: <448026.rc2616569613@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2616569613
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -10,6 +10,8 @@
> 
> +- [go-webring](https://git.sr.ht/~amolith/go-webring), a simple [webring](https://en.wikipedia.org/wiki/Webring) implementation. Available as [services.go.webring](#opt-services.go-webring.enable).

The option reference has an incorrect dot separator. It should be "services.go-webring.enable" not "services.go.webring.enable" to match the actual module path defined in the service configuration.
```suggestion
- [go-webring](https://git.sr.ht/~amolith/go-webring), a simple [webring](https://en.wikipedia.org/wiki/Webring) implementation. Available as [services.go-webring](#opt-services.go-webring.enable).
```
