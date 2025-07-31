From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich-public-proxy: Add `publicBaseUrl` setting
Date: Thu, 31 Jul 2025 05:43:18 +0000
Message-ID: <429753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429753
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPP 1.12 added a `PUBLIC_BASE_URL` envvar to control the base URL used to generate `og:image` preview metadata. This is backwards-compatibly derived from the incoming request's host header. To set it properly, it needs to be set on the systemd service's environment. We should add a `services.immich-public-proxy.publicBaseUrl` setting to set this. It should be optional since IPP supports the use case of serving the same instance under multiple domains, in which case we don't want to set the envvar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429753
