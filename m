From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.musl-*: Fix locale bugs
Date: Fri, 06 Mar 2026 18:22:33 +0000
Message-ID: <497199.c4013293161@nixpkgs.nixlore.dev>
In-Reply-To: <497199@nixpkgs.nixlore.dev>
References: <497199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497199#issuecomment-4013293161
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR description mentions [CVE-2020-28928](https://github.com/advisories/GHSA-7gwx-j9qc-6c6w), but that one was already fixed in musl 1.2.2. The base version here is 1.2.5. Are both openwall patches for [CVE-2025-26519](https://github.com/advisories/GHSA-xpv5-92cc-8f65)?

Good catch, that's my bad. The two patches together address the 2025 CVE. Fixed the description.
