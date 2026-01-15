From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2025.7.0 -> 2025.12.2; use nix-update-script
Date: Thu, 15 Jan 2026 06:36:52 +0000
Message-ID: <477674.c3753108826@nixpkgs.nixlore.dev>
In-Reply-To: <477674@nixpkgs.nixlore.dev>
References: <477674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477674#issuecomment-3753108826
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, the 25.11 version (2025.7.0) shouldn't be affected by [CVE-2025-66482](https://nvd.nist.gov/vuln/detail/CVE-2025-66482):

> Starting with version 2025.9.1

Since backporting this update would definitely be breaking, how about we just patch the remaining [CVE-2025-66402](https://nvd.nist.gov/vuln/detail/CVE-2025-66402), instead?
