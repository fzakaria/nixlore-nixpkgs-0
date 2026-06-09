From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 1.4.3 -> 1.5.2
Date: Tue, 09 Jun 2026 21:27:19 +0000
Message-ID: <525764.r4462573851@nixpkgs.nixlore.dev>
In-Reply-To: <525764@nixpkgs.nixlore.dev>
References: <525764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525764#pullrequestreview-4462573851
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

blog: https://blog.clamav.net/
changelog: https://github.com/Cisco-Talos/clamav/releases/tag/clamav-1.5.2
diff: https://github.com/Cisco-Talos/clamav/compare/clamav-1.4.3...clamav-1.5.2

Changes LGTM.

Presumably fixes https://www.cve.org/CVERecord?id=CVE-2026-20031? We should probably backport `1.4.4` for `25.11`.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
